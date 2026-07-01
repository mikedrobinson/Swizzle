
#import "Swizzle.h"
@import Foundation;

void swizzle(Class cls, SEL orig, SEL new) {

    NSLog(@"SB** Swizzling %@", NSStringFromSelector(orig));

    Method origM = class_getInstanceMethod(cls, orig);
    Method newM = class_getInstanceMethod(cls, new);

    BOOL didAddMethod2 = class_addMethod(cls,
                                         orig,
                                         method_getImplementation(newM),
                                         method_getTypeEncoding(newM));
    if (didAddMethod2)
    {
        class_replaceMethod(cls,
                            new,
                            method_getImplementation(origM),
                            method_getTypeEncoding(origM));
    }else{
        method_exchangeImplementations(origM,
                                       newM);
    }
}
