#import "Swizzle.h"

@import UIKit;

@implementation UIView (Swizzling)

+(void)load {
    static dispatch_once_t onceToken;

    dispatch_once(&onceToken, ^{
        Class class = [self class];
        NSLog(@"MR** Swizzling %@", class);

        swizzle(class, @selector(setFrame:), @selector(swiz_setFrame:));
        
    });
}

-(void)swiz_setFrame:(CGRect)frame
{
    NSLog(@"MR** %@ %s", @(frame), __func__);
    [self swiz_setFrame:frame];
}

@end
