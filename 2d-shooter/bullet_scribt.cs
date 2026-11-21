using Godot;
using System;




public partial class MyNode : Node
{
	Vector2 direction;
	float max_despawn_time = 0.5f;
	float time;
	InstancePlaceholder instanz_explosion;

	private float vec_lenght(Vector2 dir)
	{
		return Mathf.Sqrt( dir.X*dir.X + dir.Y*dir.Y );
	}
	public override void _Ready()
	{
		
	}
}   
