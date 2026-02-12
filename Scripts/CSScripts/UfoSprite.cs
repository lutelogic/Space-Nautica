using Godot;
using System;

public partial class UfoSprite : AnimatedSprite2D
{
	[Export] public float MinSpeed = 100.0f;
	[Export] public float MaxSpeed = 300.0f;
	[Export] public float BobFrequency = 0.005f;
	[Export] public float BobAmplification = 150.0f;

	private float _currentSpeed;
	private bool _isActive = false;
	private int _direction = 1;
	private bool _isStraightPath = false;
	private float _baseHeight;
	private Godot.Vector2 screenSize => GetViewportRect().Size;

	public override void _Ready()
	{
		Hide();
		GetNode<Timer>("../Timer").Timeout += OnTimerTimeout;
	}

	public override void _Process(double delta)
	{
		if (!_isActive) return;

		// C# math requires casting delta to float
		Godot.Vector2 pos = Position;
		pos.X += (_currentSpeed * _direction) * (float)delta;

		if (!_isStraightPath)
		{
			float time = Time.GetTicksMsec();
			float wave = (float)Math.Sin(time * BobFrequency) * BobAmplification;
			pos.Y = _baseHeight + wave;

			// Adding in some tilt logic to spice it up
			Rotation = (float)Math.Cos(time * BobFrequency) * 0.2f;
		}
		else
		{
			Rotation = 0; //stays level if flying straight
		}

		Position = pos;	

		if ((_direction == 1 && Position.X > screenSize.X + 200) ||
			(_direction == -1 && Position.X < -200))
		{
			_isActive = false;
			Hide();

			var timer = GetNode<Timer>("../Timer");
			timer.WaitTime = GD.RandRange(2.0, 5.0);
			timer.Start();
		}
	}

	public void StartUFOFlight()
	{
		_isActive = true;

		//1. Randomoize the speed of UFO
		_currentSpeed = (float)GD.RandRange(MinSpeed, MaxSpeed);

		//2. 50/50 Chance for direction
		if (GD.Randf() > 0.5f)
		{
			_direction = 1;
			Position = new Godot.Vector2(-100, (float)GD.RandRange(screenSize.Y * 0.2, screenSize.Y * 0.8));
			FlipH = false;
		}
		else
		{
			_direction = -1;
			Position = new Godot.Vector2(screenSize.X + 100, (float)GD.RandRange(screenSize.Y * 0.2, screenSize.Y * 0.8));
			FlipH = true;
		}

		//3.  Randomize Path Type (straigh vs wavy)
		_isStraightPath = GD.Randf() > 0.7f; // 30% chance to be straight
		_baseHeight = Position.Y;

		Show();
	}

	private void OnTimerTimeout()
	{
		StartUFOFlight();
	}

}
