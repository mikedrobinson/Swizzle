
#import "Swizzle.h"

@import UIKit;

@implementation UIViewController (Swizzling)

+(void)load {
    static dispatch_once_t onceToken;

    dispatch_once(&onceToken, ^{
        Class class = [self class];
        NSLog(@"MR** Swizzling %@", class);

        swizzle(class, @selector(viewDidLoad), @selector(swiz_viewDidLoad));
        swizzle(class, @selector(viewWillAppear:), @selector(swiz_viewWillAppear:));
        swizzle(class, @selector(viewDidAppear:),  @selector(swiz_viewDidAppear:));
        swizzle(class, @selector(viewWillDisappear:), @selector(swiz_viewWillDisappear:));
        swizzle(class, @selector(viewDidDisappear:),  @selector(swiz_viewDidDisappear:));
        swizzle(class, @selector(supportedInterfaceOrientations), @selector(swiz_supportedInterfaceOrientations));
        swizzle(class, @selector(shouldAutorotate), @selector(swiz_shouldAutorotate));
        swizzle(class, @selector(prefersStatusBarHidden), @selector(swiz_prefersStatusBarHidden));
        swizzle(class, @selector(preferredContentSize), @selector(swiz_preferredContentSize));

        swizzle(class,
                @selector(viewWillTransitionToSize:withTransitionCoordinator:),
                @selector(swiz_viewWillTransitionToSize:withTransitionCoordinator:));
        swizzle(class,
                @selector(childViewControllerForStatusBarHidden),
                @selector(swiz_childViewControllerForStatusBarHidden));
    });
}

-(void)swiz_viewDidLoad
{
    NSString *vcId;
    if(self.accessibilityLabel && ![self.accessibilityLabel isEqual: @""]) {
        vcId = self.accessibilityLabel;
    } else {
        vcId = [[self class] description];
    }
    NSLog(@"MR** %@ %s", vcId, __func__);
    [self swiz_viewDidLoad];
}

-(void)swiz_viewWillAppear:(BOOL)animated {
    NSString *vcId;
    if(self.accessibilityLabel && ![self.accessibilityLabel isEqual: @""]) {
        vcId = self.accessibilityLabel;
    } else {
        vcId = [[self class] description];
    }
    NSLog(@"MR** %@ %s %@", vcId, __func__ , animated? @"YES":@"NO");
    [self swiz_viewWillAppear:animated];
}

-(void)swiz_viewDidAppear:(BOOL)animated {
    NSString *vcId;
    if(self.accessibilityLabel && ![self.accessibilityLabel isEqual: @""]) {
        vcId = self.accessibilityLabel;
    } else {
        vcId = [[self class] description];
    }
    NSLog(@"MR** %@ %s %@", vcId, __func__, animated? @"YES":@"NO");
    [self swiz_viewDidAppear:animated];
}

-(void)swiz_viewWillDisappear:(BOOL)animated {
    NSString *vcId;
    if(self.accessibilityLabel && ![self.accessibilityLabel isEqual: @""]) {
        vcId = self.accessibilityLabel;
    } else {
        vcId = [[self class] description];
    }
    NSLog(@"MR** %@ %s %@",  vcId, __func__ , animated? @"YES":@"NO");
    [self swiz_viewWillDisappear:animated];
}

-(void)swiz_viewDidDisappear:(BOOL)animated {
    NSString *vcId;
    if(self.accessibilityLabel && ![self.accessibilityLabel isEqual: @""]) {
        vcId = self.accessibilityLabel;
    } else {
        vcId = [[self class] description];
    }
    NSLog(@"MR** %@ %s %@", vcId, __func__, animated? @"YES":@"NO");
    [self swiz_viewDidDisappear:animated];
}

-(BOOL)swiz_shouldAutorotate
{
    BOOL shouldAutorotate = [self swiz_shouldAutorotate];
    NSString *vcId;
    if(self.accessibilityLabel && ![self.accessibilityLabel isEqual: @""]) {
        vcId = self.accessibilityLabel;
    } else {
        vcId = [[self class] description];
    }
    NSLog(@"MR** %@ %s %@", vcId, __func__, (shouldAutorotate? @"YES":@"NO"));
    return shouldAutorotate;
}

-(UIInterfaceOrientationMask)swiz_supportedInterfaceOrientations
{
    UIInterfaceOrientationMask orientationMask = [self swiz_supportedInterfaceOrientations];
    NSString *maskString;
    switch (orientationMask) {
        case UIInterfaceOrientationMaskPortrait:
            maskString = @"Portrait";
            break;
        case UIInterfaceOrientationMaskLandscapeLeft:
            maskString = @"LandscapeLeft";
            break;
        case UIInterfaceOrientationMaskLandscapeRight:
            maskString = @"LandscapeRight";
            break;
        case UIInterfaceOrientationMaskPortraitUpsideDown:
            maskString = @"PortraitUpsideDown";
            break;
        case UIInterfaceOrientationMaskLandscape:
            maskString = @"Landscape";
            break;
        case UIInterfaceOrientationMaskAll:
            maskString = @"All";
            break;
        case UIInterfaceOrientationMaskAllButUpsideDown:
            maskString = @"AllButUpsideDown";
            break;
        default:
            maskString = @"Unknown";
            break;
    }
    NSString *vcId;
    if(self.accessibilityLabel && ![self.accessibilityLabel isEqual: @""]) {
        vcId = self.accessibilityLabel;
    } else {
        vcId = [[self class] description];
    }
    NSLog(@"MR** %@ %s - %@", vcId, __func__, maskString);
    return orientationMask;
}

- (void)swiz_viewWillTransitionToSize:(CGSize)size withTransitionCoordinator:(id<UIViewControllerTransitionCoordinator>)coordinator {
    NSString *vcId;
    if(self.accessibilityLabel && ![self.accessibilityLabel isEqual: @""]) {
        vcId = self.accessibilityLabel;
    } else {
        vcId = [[self class] description];
    }
    NSLog(@"MR** %@ %s %@", vcId, __func__, NSStringFromCGSize(size));
    [self swiz_viewWillTransitionToSize:size withTransitionCoordinator:coordinator];
}

- (CGSize)swiz_preferredContentSize {
    CGSize size = [self swiz_preferredContentSize];
    NSString *vcId;
    if(self.accessibilityLabel && ![self.accessibilityLabel isEqual: @""]) {
        vcId = self.accessibilityLabel;
    } else {
        vcId = [[self class] description];
    }
    NSLog(@"MR** %@ %s %@", vcId, __func__, NSStringFromCGSize(size));
    return size;
}

- (UIViewController *)swiz_childViewControllerForStatusBarHidden {
    UIViewController *child = [self swiz_childViewControllerForStatusBarHidden];
    NSString *vcId;
    if(self.accessibilityLabel && ![self.accessibilityLabel isEqual: @""]) {
        vcId = self.accessibilityLabel;
    } else {
        vcId = [[self class] description];
    }
    NSLog(@"MR** %@ %s %@", vcId, __func__, child);
    return child;
}

- (BOOL)swiz_prefersStatusBarHidden {
    BOOL hidden = [self swiz_prefersStatusBarHidden];
    NSString *vcId;
    if(self.accessibilityLabel && ![self.accessibilityLabel isEqual: @""]) {
        vcId = self.accessibilityLabel;
    } else {
        vcId = [[self class] description];
    }
    NSLog(@"MR** %@ %s %@", vcId, __func__, hidden ? @"YES" : @"NO" );
    return hidden;
}

@end
