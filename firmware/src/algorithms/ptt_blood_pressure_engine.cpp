/**
 * @file ptt_blood_pressure_engine.cpp
 * @brief Pulse Transit Time (PTT) Continuous Cuffless Blood Pressure Engine
 * @details Implements the physical Moens-Korteweg and Hughes vascular elasticity model:
 *          PWV = L / PTT
 *          BP = a * ln(1 / PTT^2) + b
 */

#include <math.h>
#include <stdint.h>

class PTTBloodPressureEngine {
public:
    PTTBloodPressureEngine(float arm_length_m = 0.65f)
        : L(arm_length_m), cal_a_sbp(142.5f), cal_b_sbp(-52.0f),
          cal_a_dbp(95.0f), cal_b_dbp(-34.0f) {}

    /**
     * @brief Derives Systolic and Diastolic Blood Pressure from microsecond timestamps
     * @param t_ecg_r_peak_us Timestamp of ECG R-wave peak
     * @param t_ppg_foot_us Timestamp of distal digital arteriole PPG pulse arrival
     * @param out_sbp Output Systolic Blood Pressure (mmHg)
     * @param out_dbp Output Diastolic Blood Pressure (mmHg)
     * @param out_pwv Output Pulse Wave Velocity (m/s)
     * @return true if valid physiological range, false if corrupted
     */
    bool computeBP(uint32_t t_ecg_r_peak_us, uint32_t t_ppg_foot_us,
                   float &out_sbp, float &out_dbp, float &out_pwv) {
        if (t_ppg_foot_us <= t_ecg_r_peak_us) return false;

        float ptt_sec = (t_ppg_foot_us - t_ecg_r_peak_us) / 1000000.0f; // in seconds

        // Physiological check: PTT between heart and finger is typically 120ms to 280ms
        if (ptt_sec < 0.100f || ptt_sec > 0.350f) return false;

        out_pwv = L / ptt_sec; // Pulse Wave Velocity (m/s)

        // Moens-Korteweg logarithmic calibration
        out_sbp = cal_a_sbp * log(1.0f / (ptt_sec * ptt_sec)) + cal_b_sbp;
        out_dbp = cal_a_dbp * log(1.0f / (ptt_sec * ptt_sec)) + cal_b_dbp;

        // Physiological limits clamping
        if (out_sbp < 70.0f || out_sbp > 220.0f) return false;
        if (out_dbp < 40.0f || out_dbp > 130.0f) return false;

        return true;
    }

private:
    float L; // Distance between heart and finger sensor (meters)
    float cal_a_sbp, cal_b_sbp;
    float cal_a_dbp, cal_b_dbp;
};
