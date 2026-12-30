using UnityEngine;

/// <summary>
/// Orbits the camera around the flock: drag to rotate, scroll or pinch to zoom.
/// Drifts slowly on its own while nobody is touching it.
/// </summary>
public class CameraOrbit : MonoBehaviour
{
    #region Inspector

    [Header("Orbit")]
    [Tooltip("World point the camera orbits around and looks at.")]
    [SerializeField] private Vector3 orbitCenter = new Vector3(0f, -4f, 0f);

    [Tooltip("Starting distance from the center, in meters.")]
    [SerializeField, Min(1f)] private float startDistanceMeters = 26f;

    [Tooltip("Starting horizontal angle around the center, in degrees.")]
    [SerializeField, Range(0f, 360f)] private float startYawDegrees;

    [Tooltip("Starting angle above the horizon, in degrees.")]
    [SerializeField, Range(-15f, 70f)] private float startPitchDegrees = 9f;

    [Header("Idle Motion")]
    [Tooltip("Automatic orbit speed in degrees per second.")]
    [SerializeField] private float idleSpeedDegrees = 2.5f;

    [Tooltip("Time without input before the automatic orbit resumes, in seconds.")]
    [SerializeField, Min(0f)] private float idleDelaySeconds = 2f;

    [Tooltip("How far the camera floats up and down, in meters.")]
    [SerializeField, Min(0f)] private float driftHeightMeters = 1.5f;

    [Tooltip("Time for one full up and down drift, in seconds.")]
    [SerializeField, Min(0.1f)] private float driftPeriodSeconds = 18f;

    [Header("Controls")]
    [Tooltip("Rotation when dragging across the full screen height, in degrees.")]
    [SerializeField, Min(0f)] private float dragDegreesPerScreen = 150f;

    [Tooltip("Fraction of the distance zoomed per scroll step.")]
    [SerializeField, Range(0f, 0.5f)] private float zoomPerScrollStep = 0.1f;

    [Tooltip("Lowest and highest angle above the horizon, in degrees.")]
    [SerializeField] private Vector2 pitchLimitsDegrees = new Vector2(-15f, 70f);

    [Tooltip("Closest and farthest distance from the center, in meters.")]
    [SerializeField] private Vector2 distanceLimitsMeters = new Vector2(10f, 32f);

    [Tooltip("How quickly the camera catches up with the input.")]
    [SerializeField, Min(0.1f)] private float smoothing = 8f;

    #endregion

    #region Private Fields

    private float targetYaw;
    private float targetPitch;
    private float targetDistance;
    private float currentYaw;
    private float currentPitch;
    private float currentDistance;
    private float secondsSinceInput;
    private float idleBlend = 1f;
    private bool isDragging;
    private Vector2 lastPointerPosition;

    #endregion

    #region Unity Lifecycle

    private void Start()
    {
        ResetToStart();
        secondsSinceInput = idleDelaySeconds;
        UpdatePosition(0f);
    }

    private void LateUpdate()
    {
        secondsSinceInput += Time.deltaTime;

        if (Input.touchCount >= 2) ReadPinch();
        else ReadPointer();

        ApplyIdleMotion();

        float blend = 1f - Mathf.Exp(-smoothing * Time.deltaTime);
        currentYaw = Mathf.Lerp(currentYaw, targetYaw, blend);
        currentPitch = Mathf.Lerp(currentPitch, targetPitch, blend);
        currentDistance = Mathf.Lerp(currentDistance, targetDistance, blend);

        float drift = Mathf.Sin(Time.timeSinceLevelLoad / driftPeriodSeconds * Mathf.PI * 2f);
        UpdatePosition(drift * driftHeightMeters);
    }

    #endregion

    #region Private Methods

    private void ReadPointer()
    {
        Vector2 pointerPosition = Input.mousePosition;

        if (Input.GetMouseButton(0))
        {
            if (isDragging) Rotate((pointerPosition - lastPointerPosition) / Screen.height);
            isDragging = true;
            secondsSinceInput = 0f;
        }
        else
        {
            isDragging = false;
        }

        lastPointerPosition = pointerPosition;

        float scroll = Mathf.Clamp(Input.mouseScrollDelta.y, -1f, 1f);
        if (scroll != 0f) Zoom(1f - scroll * zoomPerScrollStep);
    }

    private void ReadPinch()
    {
        // Restart the drag when a finger lifts, so the view does not jump.
        isDragging = false;

        Touch first = Input.GetTouch(0);
        Touch second = Input.GetTouch(1);
        float currentGap = Vector2.Distance(first.position, second.position);
        float previousGap = Vector2.Distance(first.position - first.deltaPosition, second.position - second.deltaPosition);
        if (currentGap > 1f && previousGap > 1f) Zoom(previousGap / currentGap);
    }

    private void Rotate(Vector2 dragInScreens)
    {
        targetYaw += dragInScreens.x * dragDegreesPerScreen;
        targetPitch -= dragInScreens.y * dragDegreesPerScreen;
        targetPitch = Mathf.Clamp(targetPitch, pitchLimitsDegrees.x, pitchLimitsDegrees.y);
    }

    private void Zoom(float distanceFactor)
    {
        targetDistance = Mathf.Clamp(targetDistance * distanceFactor, distanceLimitsMeters.x, distanceLimitsMeters.y);
        secondsSinceInput = 0f;
    }

    private void ApplyIdleMotion()
    {
        float targetBlend = secondsSinceInput >= idleDelaySeconds ? 1f : 0f;
        idleBlend = Mathf.MoveTowards(idleBlend, targetBlend, Time.deltaTime);
        targetYaw += idleSpeedDegrees * idleBlend * Time.deltaTime;
    }

    private void ResetToStart()
    {
        currentYaw = targetYaw = startYawDegrees;
        currentPitch = targetPitch = startPitchDegrees;
        currentDistance = targetDistance = startDistanceMeters;
    }

    private void UpdatePosition(float driftMeters)
    {
        Quaternion orbitRotation = Quaternion.Euler(currentPitch, currentYaw, 0f);
        transform.position = orbitCenter + orbitRotation * Vector3.back * currentDistance + Vector3.up * driftMeters;
        transform.LookAt(orbitCenter);
    }

    #endregion

    #region Editor

#if UNITY_EDITOR
    private void OnValidate()
    {
        if (Application.isPlaying) return;
        ResetToStart();
        UpdatePosition(0f);
    }
#endif

    #endregion
}
