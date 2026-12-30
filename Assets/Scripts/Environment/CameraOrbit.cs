using UnityEngine;

/// <summary>
/// Slowly orbits the camera around the flock, with a gentle vertical drift.
/// Keeps the whole swimming area in view without any input.
/// </summary>
public class CameraOrbit : MonoBehaviour
{
    #region Inspector

    [Header("Orbit")]
    [Tooltip("World point the camera orbits around and looks at.")]
    [SerializeField] private Vector3 orbitCenter = new Vector3(0f, -4f, 0f);

    [Tooltip("Horizontal distance from the center, in meters.")]
    [SerializeField, Min(1f)] private float orbitRadiusMeters = 26f;

    [Tooltip("Camera height above the center, in meters.")]
    [SerializeField] private float heightMeters = 4f;

    [Tooltip("Orbit speed in degrees per second.")]
    [SerializeField] private float orbitSpeedDegrees = 2.5f;

    [Tooltip("Starting angle around the center, in degrees.")]
    [SerializeField, Range(0f, 360f)] private float startAngleDegrees = 180f;

    [Header("Drift")]
    [Tooltip("How far the camera floats up and down, in meters.")]
    [SerializeField, Min(0f)] private float driftHeightMeters = 1.5f;

    [Tooltip("Time for one full up and down drift, in seconds.")]
    [SerializeField, Min(0.1f)] private float driftPeriodSeconds = 18f;

    #endregion

    #region Private Fields

    private float elapsedSeconds;

    #endregion

    #region Unity Lifecycle

    private void Start()
    {
        UpdatePosition();
    }

    private void LateUpdate()
    {
        elapsedSeconds += Time.deltaTime;
        UpdatePosition();
    }

    #endregion

    #region Private Methods

    private void UpdatePosition()
    {
        float angleDegrees = startAngleDegrees + elapsedSeconds * orbitSpeedDegrees;
        float drift = Mathf.Sin(elapsedSeconds / driftPeriodSeconds * Mathf.PI * 2f) * driftHeightMeters;
        Vector3 offset = Quaternion.Euler(0f, angleDegrees, 0f) * Vector3.forward * orbitRadiusMeters;

        transform.position = orbitCenter + offset + Vector3.up * (heightMeters + drift);
        transform.LookAt(orbitCenter);
    }

    #endregion

    #region Editor

#if UNITY_EDITOR
    private void OnValidate()
    {
        if (!Application.isPlaying) UpdatePosition();
    }
#endif

    #endregion
}
