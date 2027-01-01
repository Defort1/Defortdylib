#import <Foundation/Foundation.h>
#import <math.h>

@interface BallPredictor : NSObject

+ (NSArray<NSDictionary *> *)predictTrajectoryX:(double)x
                                              y:(double)y
                                              z:(double)z
                                             vx:(double)vx
                                             vy:(double)vy
                                             vz:(double)vz
                                         gravity:(double)gravity
                                         floorY:(double)floorY
                                        duration:(double)duration
                                        interval:(double)interval
                                     restitution:(double)restitution;

@end

@implementation BallPredictor

+ (NSArray<NSDictionary *> *)predictTrajectoryX:(double)x
                                              y:(double)y
                                              z:(double)z
                                             vx:(double)vx
                                             vy:(double)vy
                                             vz:(double)vz
                                         gravity:(double)gravity
                                         floorY:(double)floorY
                                        duration:(double)duration
                                        interval:(double)interval
                                     restitution:(double)restitution {

    NSMutableArray<NSDictionary *> *points = [NSMutableArray array];

    if (duration <= 0.0 || interval <= 0.0 || gravity < 0.0) {
        return points;
    }

    restitution = fmax(0.0, fmin(restitution, 1.0));

    double t = 0.0;

    while (t <= duration + 1e-9) {
        [points addObject:@{
            @"time": @(t),
            @"x": @(x),
            @"y": @(y),
            @"z": @(z)
        }];

        double dt = fmin(interval, duration - t);
        if (dt <= 1e-9) {
            break;
        }

        // Simple ballistic motion under constant gravity.
        y += vy * dt - 0.5 * gravity * dt * dt;
        x += vx * dt;
        z += vz * dt;
        vy -= gravity * dt;

        // Approximate bounce against a flat floor.
        if (y < floorY) {
            y = floorY;
            if (vy < 0.0) {
                vy = -vy * restitution;
            }
        }

        t += dt;
    }

    return points;
}

@end
