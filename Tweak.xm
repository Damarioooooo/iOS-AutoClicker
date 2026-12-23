#import <UIKit/UIKit.h>
#import <Foundation/Foundation.h>

@interface SACOverlay : NSObject
@property(nonatomic,strong) UIWindow *window;
@property(nonatomic,strong) UIView *panel;
@property(nonatomic,strong) UIView *target;
@property(nonatomic,strong) UILabel *status;
@property(nonatomic,strong) UITextField *interval;
@property(nonatomic,strong) UITextField *duration;
@property(nonatomic,assign) BOOL running;
@end

@implementation SACOverlay
+ (instancetype)shared {
    static SACOverlay *instance;
    static dispatch_once_t once;
    dispatch_once(&once, ^{ instance = [SACOverlay new]; });
    return instance;
}
- (void)show {
    if (self.window) return;
    CGRect bounds = UIScreen.mainScreen.bounds;
    self.window = [[UIWindow alloc] initWithFrame:bounds];
    self.window.windowLevel = UIWindowLevelAlert + 10;
    self.window.backgroundColor = UIColor.clearColor;
    self.window.rootViewController = [UIViewController new];
    self.window.rootViewController.view.backgroundColor = UIColor.clearColor;

    self.target = [[UIView alloc] initWithFrame:CGRectMake(bounds.size.width/2-22, bounds.size.height/2-22, 44, 44)];
    self.target.backgroundColor = [[UIColor systemBlueColor] colorWithAlphaComponent:.25];
    self.target.layer.borderColor = UIColor.systemBlueColor.CGColor;
    self.target.layer.borderWidth = 2;
    self.target.layer.cornerRadius = 22;
    UIPanGestureRecognizer *targetDrag = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(moveTarget:)];
    [self.target addGestureRecognizer:targetDrag];
    [self.window.rootViewController.view addSubview:self.target];

    self.panel = [[UIView alloc] initWithFrame:CGRectMake(18, 90, 230, 158)];
    self.panel.backgroundColor = [UIColor colorWithWhite:.08 alpha:.94];
    self.panel.layer.cornerRadius = 14;
    self.panel.layer.borderColor = [UIColor colorWithWhite:.35 alpha:1].CGColor;
    self.panel.layer.borderWidth = 1;
    [self.window.rootViewController.view addSubview:self.panel];

    UILabel *title = [[UILabel alloc] initWithFrame:CGRectMake(12, 8, 206, 24)];
    title.text = @"Simple AutoClicker";
    title.textColor = UIColor.whiteColor;
    title.font = [UIFont boldSystemFontOfSize:16];
    [self.panel addSubview:title];

    self.interval = [self field:@"Interval (ms)" y:38 initial:@"100"];
    self.duration = [self field:@"Duration (sec)" y:72 initial:@"0"];
    self.status = [[UILabel alloc] initWithFrame:CGRectMake(12, 112, 100, 30)];
    self.status.text = @"Stopped";
    self.status.textColor = UIColor.whiteColor;
    [self.panel addSubview:self.status];

    UIButton *toggle = [UIButton buttonWithType:UIButtonTypeSystem];
    toggle.frame = CGRectMake(120, 112, 96, 30);
    [toggle setTitle:@"Start" forState:UIControlStateNormal];
    [toggle addTarget:self action:@selector(toggle:) forControlEvents:UIControlEventTouchUpInside];
    [self.panel addSubview:toggle];

    UIPanGestureRecognizer *panelDrag = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(movePanel:)];
    [self.panel addGestureRecognizer:panelDrag];
    self.window.hidden = NO;
}
- (UITextField *)field:(NSString *)placeholder y:(CGFloat)y initial:(NSString *)initial {
    UITextField *f = [[UITextField alloc] initWithFrame:CGRectMake(12,y,206,28)];
    f.placeholder = placeholder;
    f.text = initial;
    f.textColor = UIColor.whiteColor;
    f.keyboardType = UIKeyboardTypeDecimalPad;
    f.backgroundColor = [UIColor colorWithWhite:.2 alpha:1];
    f.layer.cornerRadius = 5;
    f.leftView = [[UIView alloc] initWithFrame:CGRectMake(0,0,6,1)];
    f.leftViewMode = UITextFieldViewModeAlways;
    [self.panel addSubview:f];
    return f;
}
- (void)moveTarget:(UIPanGestureRecognizer *)g {
    self.target.center = [g locationInView:self.window.rootViewController.view];
}
- (void)movePanel:(UIPanGestureRecognizer *)g {
    CGPoint t = [g translationInView:self.panel.superview];
    self.panel.center = CGPointMake(self.panel.center.x+t.x,self.panel.center.y+t.y);
    [g setTranslation:CGPointZero inView:self.panel.superview];
}
- (void)toggle:(UIButton *)sender {
    // UI scaffold only: no synthetic touch backend is wired yet.
    self.running = !self.running;
    [sender setTitle:(self.running ? @"Stop" : @"Start") forState:UIControlStateNormal];
    self.status.text = self.running ? @"Armed (UI only)" : @"Stopped";
}
@end

%ctor {
    @autoreleasepool {
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2*NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [[SACOverlay shared] show];
        });
    }
}
