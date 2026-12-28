// DefortWelcome.m — Injectable Welcome Screen Dylib
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import <SafariServices/SafariServices.h>
#import <AudioToolbox/AudioToolbox.h>

static const CGFloat kDefortRed  = 0.85f;
static const CGFloat kDefortDark = 0.04f;
static NSString *kDevURL = @"https://discord.com/users/1202848241251651620";

@interface DefortWelcomeController : UIViewController
@property (nonatomic, strong) CAGradientLayer *bgGradient;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UILabel *subtitleLabel;
@property (nonatomic, strong) UILabel *welcomeLabel;
@property (nonatomic, strong) UILabel *hintLabel;
@property (nonatomic, strong) UISwitch *soundSwitch;
@property (nonatomic, strong) UIButton *enterButton;
@property (nonatomic, strong) UIButton *devButton;
@property (nonatomic, strong) UILabel *footerLabel;
@end

@implementation DefortWelcomeController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor blackColor];

    self.bgGradient = [CAGradientLayer layer];
    self.bgGradient.frame = self.view.bounds;
    self.bgGradient.colors = @[
        (id)[UIColor colorWithWhite:kDefortDark alpha:1].CGColor,
        (id)[UIColor colorWithRed:kDefortRed green:0.05 blue:0.08 alpha:0.9].CGColor,
        (id)[UIColor blackColor].CGColor
    ];
    self.bgGradient.locations = @[@0.0, @0.45, @1.0];
    self.bgGradient.startPoint = CGPointMake(0.5, 0.0);
    self.bgGradient.endPoint   = CGPointMake(0.5, 1.0);
    [self.view.layer insertSublayer:self.bgGradient atIndex:0];

    self.titleLabel = [[UILabel alloc] init];
    self.titleLabel.text = @"DEFORT IPA";
    self.titleLabel.textColor = [UIColor whiteColor];
    self.titleLabel.font = [UIFont systemFontOfSize:48 weight:UIFontWeightHeavy];
    self.titleLabel.textAlignment = NSTextAlignmentCenter;
    self.titleLabel.adjustsFontSizeToFitWidth = YES;
    self.titleLabel.alpha = 0;
    self.titleLabel.transform = CGAffineTransformMakeScale(0.6, 0.6);
    [self.view addSubview:self.titleLabel];

    self.subtitleLabel = [[UILabel alloc] init];
    self.subtitleLabel.text = @"WELCOME TO DEFORT";
    self.subtitleLabel.textColor = [UIColor colorWithRed:1.0 green:0.15 blue:0.15 alpha:1];
    self.subtitleLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightBold];
    self.subtitleLabel.textAlignment = NSTextAlignmentCenter;
    self.subtitleLabel.alpha = 0;
    [self.view addSubview:self.subtitleLabel];

    self.welcomeLabel = [[UILabel alloc] init];
    self.welcomeLabel.text = @"مرحباً بك";
    self.welcomeLabel.textColor = [UIColor whiteColor];
    self.welcomeLabel.font = [UIFont systemFontOfSize:36 weight:UIFontWeightBold];
    self.welcomeLabel.textAlignment = NSTextAlignmentCenter;
    self.welcomeLabel.alpha = 0;
    [self.view addSubview:self.welcomeLabel];

    self.hintLabel = [[UILabel alloc] init];
    self.hintLabel.text = @"اختر وجهتك للمتابعة";
    self.hintLabel.textColor = [UIColor colorWithWhite:0.75 alpha:1];
    self.hintLabel.font = [UIFont systemFontOfSize:15 weight:UIFontWeightRegular];
    self.hintLabel.textAlignment = NSTextAlignmentCenter;
    self.hintLabel.alpha = 0;
    [self.view addSubview:self.hintLabel];

    UIView *soundBox = [[UIView alloc] init];
    soundBox.backgroundColor = [UIColor colorWithWhite:0.10 alpha:0.9];
    soundBox.layer.cornerRadius = 16;
    soundBox.alpha = 0;
    soundBox.tag = 100;
    [self.view addSubview:soundBox];

    UILabel *soundLbl = [[UILabel alloc] init];
    soundLbl.text = @"إيقاف صوت الأزرار؟";
    soundLbl.textColor = [UIColor colorWithWhite:0.9 alpha:1];
    soundLbl.font = [UIFont systemFontOfSize:16 weight:UIFontWeightMedium];
    soundLbl.translatesAutoresizingMaskIntoConstraints = NO;
    [soundBox addSubview:soundLbl];

    self.soundSwitch = [[UISwitch alloc] init];
    self.soundSwitch.onTintColor = [UIColor colorWithRed:kDefortRed green:0.1 blue:0.1 alpha:1];
    self.soundSwitch.translatesAutoresizingMaskIntoConstraints = NO;
    [soundBox addSubview:self.soundSwitch];

    [NSLayoutConstraint activateConstraints:@[
        [soundLbl.leadingAnchor constraintEqualToAnchor:soundBox.leadingAnchor constant:18],
        [soundLbl.centerYAnchor constraintEqualToAnchor:soundBox.centerYAnchor],
        [self.soundSwitch.trailingAnchor constraintEqualToAnchor:soundBox.trailingAnchor constant:-18],
        [self.soundSwitch.centerYAnchor constraintEqualToAnchor:soundBox.centerYAnchor]
    ]];

    self.enterButton = [UIButton buttonWithType:UIButtonTypeSystem];
    [self.enterButton setTitle:@"دخول التطبيق" forState:UIControlStateNormal];
    [self.enterButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    self.enterButton.titleLabel.font = [UIFont systemFontOfSize:19 weight:UIFontWeightBold];
    self.enterButton.backgroundColor = [UIColor colorWithRed:kDefortRed green:0.12 blue:0.12 alpha:1];
    self.enterButton.layer.cornerRadius = 18;
    self.enterButton.layer.shadowColor = [UIColor colorWithRed:1.0 green:0.1 blue:0.1 alpha:0.6].CGColor;
    self.enterButton.layer.shadowOpacity = 0.8;
    self.enterButton.layer.shadowRadius = 14;
    self.enterButton.layer.shadowOffset = CGSizeZero;
    self.enterButton.alpha = 0;
    [self.enterButton addTarget:self action:@selector(enterApp) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:self.enterButton];

    self.devButton = [UIButton buttonWithType:UIButtonTypeSystem];
    [self.devButton setTitle:@"حساب المطور" forState:UIControlStateNormal];
    [self.devButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    self.devButton.titleLabel.font = [UIFont systemFontOfSize:19 weight:UIFontWeightBold];
    self.devButton.backgroundColor = [UIColor colorWithWhite:0.07 alpha:0.95];
    self.devButton.layer.cornerRadius = 18;
    self.devButton.layer.borderWidth = 1.5;
    self.devButton.layer.borderColor = [UIColor colorWithRed:1.0 green:0.1 blue:0.1 alpha:0.8].CGColor;
    self.devButton.layer.shadowColor = [UIColor colorWithRed:1.0 green:0.1 blue:0.1 alpha:0.5].CGColor;
    self.devButton.layer.shadowOpacity = 0.7;
    self.devButton.layer.shadowRadius = 12;
    self.devButton.layer.shadowOffset = CGSizeZero;
    self.devButton.alpha = 0;
    [self.devButton addTarget:self action:@selector(openDeveloper) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:self.devButton];

    self.footerLabel = [[UILabel alloc] init];
    self.footerLabel.text = @"© DEFORT TEAM";
    self.footerLabel.textColor = [UIColor colorWithWhite:0.5 alpha:1];
    self.footerLabel.font = [UIFont systemFontOfSize:12 weight:UIFontWeightRegular];
    self.footerLabel.textAlignment = NSTextAlignmentCenter;
    self.footerLabel.alpha = 0;
    [self.view addSubview:self.footerLabel];
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    self.bgGradient.frame = self.view.bounds;

    CGFloat w = self.view.bounds.size.width;
    CGFloat h = self.view.bounds.size.height;

    self.titleLabel.frame  = CGRectMake(20, h * 0.18, w - 40, 64);
    self.subtitleLabel.frame = CGRectMake(0, h * 0.25, w, 22);
    self.welcomeLabel.frame = CGRectMake(0, h * 0.31, w, 44);
    self.hintLabel.frame    = CGRectMake(0, h * 0.365, w, 20);

    UIView *soundBox = [self.view viewWithTag:100];
    soundBox.frame = CGRectMake(20, h * 0.43, w - 40, 58);

    self.enterButton.frame  = CGRectMake(20, h * 0.52, w - 40, 60);
    self.devButton.frame    = CGRectMake(20, h * 0.60, w - 40, 60);

    self.footerLabel.frame  = CGRectMake(0, h * 0.70, w, 18);
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    [self runIntroAnimation];
}

- (void)runIntroAnimation {
    [UIView animateWithDuration:0.8 delay:0.0
         usingSpringWithDamping:0.75 initialSpringVelocity:0.6
                        options:0 animations:^{
        self.titleLabel.alpha = 1;
        self.titleLabel.transform = CGAffineTransformIdentity;
    } completion:nil];

    [UIView animateWithDuration:0.5 delay:0.35 options:0 animations:^{
        self.subtitleLabel.alpha = 1;
    } completion:nil];

    [UIView animateWithDuration:0.5 delay:0.55 options:0 animations:^{
        self.welcomeLabel.alpha = 1;
        self.welcomeLabel.transform = CGAffineTransformMakeTranslation(0, -8);
    } completion:nil];

    [UIView animateWithDuration:0.5 delay:0.70 options:0 animations:^{
        self.hintLabel.alpha = 1;
    } completion:nil];

    UIView *soundBox = [self.view viewWithTag:100];
    [UIView animateWithDuration:0.5 delay:0.85 options:0 animations:^{
        soundBox.alpha = 1;
    } completion:nil];

    [UIView animateWithDuration:0.5 delay:1.00 options:0 animations:^{
        self.enterButton.alpha = 1;
    } completion:nil];

    [UIView animateWithDuration:0.5 delay:1.15 options:0 animations:^{
        self.devButton.alpha = 1;
    } completion:nil];

    [UIView animateWithDuration:0.5 delay:1.30 options:0 animations:^{
        self.footerLabel.alpha = 1;
    } completion:nil];
}

- (void)enterApp {
    if (!self.soundSwitch.isOn) {
        AudioServicesPlaySystemSound(1104);
    }
    [UIView animateWithDuration:0.3 animations:^{
        self.view.window.alpha = 0;
    } completion:^(BOOL finished) {
        self.view.window.hidden = YES;
        self.view.window.windowLevel = -1;
    }];
}

- (void)openDeveloper {
    if (!self.soundSwitch.isOn) {
        AudioServicesPlaySystemSound(1104);
    }
    NSURL *url = [NSURL URLWithString:kDevURL];
    SFSafariViewController *vc = [[SFSafariViewController alloc] initWithURL:url];
    [self presentViewController:vc animated:YES completion:nil];
}
@end

static UIWindow *gDefortWindow = nil;

__attribute__((constructor))
static void defort_init(void) {
    NSLog(@"[Defort] dylib injected into %@", [[NSBundle mainBundle] bundleIdentifier]);
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 0.6 * NSEC_PER_SEC),
                   dispatch_get_main_queue(), ^{
        UIWindow *win = [[UIWindow alloc] initWithFrame:UIScreen.mainScreen.bounds];
        win.windowLevel = UIWindowLevelAlert + 1;
        win.backgroundColor = [UIColor blackColor];
        win.rootViewController = [DefortWelcomeController new];
        win.hidden = NO;
        gDefortWindow = win;
    });
}
