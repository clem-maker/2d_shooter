using Godot;
using System;




public partial class Bullet : RigidBody2D
{
	Vector2 direction;
	float max_despawn_time = 0.5f;
	float SPEED = 2000;
	float time;
	InstancePlaceholder instanz_explosion;

	private float vec_lenght(Vector2 dir)
	{
		return Mathf.Sqrt( dir.X*dir.X + dir.Y*dir.Y );
	}
	public override void _Ready()
	{
		GetNode<Timer>("explosion_time").WaitTime = max_despawn_time;
		GetNode<Timer>("explosion_time").Start();


  		var global = GetNode("Global");
  		direction = (Vector2)global.Get("target_vec");
		LinearVelocity = direction * SPEED;
		

	}
    public override void _PhysicsProcess(double delta)
    {
        base._PhysicsProcess(delta);
		LinearVelocity = direction*SPEED;
		GD.Print(LinearVelocity);
    }

}   
