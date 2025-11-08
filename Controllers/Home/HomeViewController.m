//
// HomeViewController.m
// Log Catcher
//
// Created by Anonym on 06.11.25.
//

#import "HomeViewController.h"
#import "../../Managers/ConsoleLogManager.h"

@interface HomeViewController () <UITextFieldDelegate>

@property (strong, nonatomic) UIButton *sendLogButton;
@property (strong, nonatomic) UILabel *titleLabel;
@property (strong, nonatomic) UITextField *logMessageTextField;
@property (strong, nonatomic) UIScrollView *scrollView;
@property (strong, nonatomic) UIView *contentView;

@end

@implementation HomeViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.view.backgroundColor = [UIColor systemBackgroundColor];
    self.title = @"Home";
    
    [self setupUI];
}

- (void)setupUI {
    // Scroll View for content
    self.scrollView = [[UIScrollView alloc] init];
    self.scrollView.translatesAutoresizingMaskIntoConstraints = NO;
    self.scrollView.showsVerticalScrollIndicator = YES;
    [self.view addSubview:self.scrollView];
    
    // Content View
    self.contentView = [[UIView alloc] init];
    self.contentView.translatesAutoresizingMaskIntoConstraints = NO;
    [self.scrollView addSubview:self.contentView];
    
    // Title Label
    self.titleLabel = [[UILabel alloc] init];
    self.titleLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.titleLabel.text = @"Console Log Sender";
    self.titleLabel.font = [UIFont systemFontOfSize:28 weight:UIFontWeightBold];
    self.titleLabel.textAlignment = NSTextAlignmentCenter;
    self.titleLabel.textColor = [UIColor labelColor];
    [self.contentView addSubview:self.titleLabel];
    
    // Text Field for log message
    self.logMessageTextField = [[UITextField alloc] init];
    self.logMessageTextField.translatesAutoresizingMaskIntoConstraints = NO;
    self.logMessageTextField.placeholder = @"Enter console.log message...";
    self.logMessageTextField.borderStyle = UITextBorderStyleRoundedRect;
    self.logMessageTextField.backgroundColor = [UIColor secondarySystemBackgroundColor];
    self.logMessageTextField.textColor = [UIColor labelColor];
    self.logMessageTextField.font = [UIFont systemFontOfSize:16];
    self.logMessageTextField.delegate = self;
    [self.contentView addSubview:self.logMessageTextField];
    
    // Send Log Button
    self.sendLogButton = [UIButton buttonWithType:UIButtonTypeSystem];
    self.sendLogButton.translatesAutoresizingMaskIntoConstraints = NO;
    
    UIButtonConfiguration *sendButtonConfig = [UIButtonConfiguration filledButtonConfiguration];
    sendButtonConfig.title = @"Send Console.Log";
    sendButtonConfig.baseForegroundColor = [UIColor whiteColor];
    sendButtonConfig.baseBackgroundColor = [UIColor systemBlueColor];
    sendButtonConfig.contentInsets = NSDirectionalEdgeInsetsMake(16, 24, 16, 24);
    sendButtonConfig.titleTextAttributesTransformer = ^NSDictionary<NSAttributedStringKey, id> *(NSDictionary<NSAttributedStringKey, id> *textAttributes) {
        NSMutableDictionary<NSAttributedStringKey, id> *newAttributes = [textAttributes mutableCopy];
        newAttributes[NSFontAttributeName] = [UIFont systemFontOfSize:18 weight:UIFontWeightSemibold];
        return newAttributes;
    };
    self.sendLogButton.configuration = sendButtonConfig;
    self.sendLogButton.layer.cornerRadius = 12;
    self.sendLogButton.clipsToBounds = YES;
    [self.sendLogButton addTarget:self action:@selector(sendLogButtonTapped:) forControlEvents:UIControlEventTouchUpInside];
    [self.contentView addSubview:self.sendLogButton];
    
    // Quick Log Buttons
    UIView *quickLogsContainer = [[UIView alloc] init];
    quickLogsContainer.translatesAutoresizingMaskIntoConstraints = NO;
    [self.contentView addSubview:quickLogsContainer];
    
    UILabel *quickLogsLabel = [[UILabel alloc] init];
    quickLogsLabel.translatesAutoresizingMaskIntoConstraints = NO;
    quickLogsLabel.text = @"Quick Logs:";
    quickLogsLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightMedium];
    quickLogsLabel.textColor = [UIColor secondaryLabelColor];
    [quickLogsContainer addSubview:quickLogsLabel];
    
    NSArray *quickLogMessages = @[@"Hello World!", @"Test Log", @"Debug Info", @"Error Message"];
    UIStackView *quickLogsStack = [[UIStackView alloc] init];
    quickLogsStack.translatesAutoresizingMaskIntoConstraints = NO;
    quickLogsStack.axis = UILayoutConstraintAxisVertical;
    quickLogsStack.spacing = 12;
    quickLogsStack.distribution = UIStackViewDistributionFillEqually;
    
    for (NSString *message in quickLogMessages) {
        UIButton *quickButton = [UIButton buttonWithType:UIButtonTypeSystem];
        quickButton.translatesAutoresizingMaskIntoConstraints = NO;
        
        UIButtonConfiguration *quickButtonConfig = [UIButtonConfiguration plainButtonConfiguration];
        quickButtonConfig.title = message;
        quickButtonConfig.baseForegroundColor = [UIColor systemBlueColor];
        quickButtonConfig.background.backgroundColor = [UIColor secondarySystemBackgroundColor];
        quickButtonConfig.contentInsets = NSDirectionalEdgeInsetsMake(12, 16, 12, 16);
        quickButtonConfig.titleTextAttributesTransformer = ^NSDictionary<NSAttributedStringKey, id> *(NSDictionary<NSAttributedStringKey, id> *textAttributes) {
            NSMutableDictionary<NSAttributedStringKey, id> *newAttributes = [textAttributes mutableCopy];
            newAttributes[NSFontAttributeName] = [UIFont systemFontOfSize:15];
            return newAttributes;
        };
        quickButton.configuration = quickButtonConfig;
        quickButton.layer.cornerRadius = 8;
        quickButton.clipsToBounds = YES;
        [quickButton addTarget:self action:@selector(quickLogButtonTapped:) forControlEvents:UIControlEventTouchUpInside];
        [quickLogsStack addArrangedSubview:quickButton];
    }
    
    [quickLogsContainer addSubview:quickLogsStack];
    
    // Setup Constraints
    [NSLayoutConstraint activateConstraints:@[
        // Scroll View
        [self.scrollView.topAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.topAnchor],
        [self.scrollView.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.scrollView.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.scrollView.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],
        
        // Content View
        [self.contentView.topAnchor constraintEqualToAnchor:self.scrollView.topAnchor],
        [self.contentView.leadingAnchor constraintEqualToAnchor:self.scrollView.leadingAnchor],
        [self.contentView.trailingAnchor constraintEqualToAnchor:self.scrollView.trailingAnchor],
        [self.contentView.bottomAnchor constraintEqualToAnchor:self.scrollView.bottomAnchor],
        [self.contentView.widthAnchor constraintEqualToAnchor:self.scrollView.widthAnchor],
        
        // Title Label
        [self.titleLabel.topAnchor constraintEqualToAnchor:self.contentView.topAnchor constant:40],
        [self.titleLabel.leadingAnchor constraintEqualToAnchor:self.contentView.leadingAnchor constant:20],
        [self.titleLabel.trailingAnchor constraintEqualToAnchor:self.contentView.trailingAnchor constant:-20],
        
        // Text Field
        [self.logMessageTextField.topAnchor constraintEqualToAnchor:self.titleLabel.bottomAnchor constant:40],
        [self.logMessageTextField.leadingAnchor constraintEqualToAnchor:self.contentView.leadingAnchor constant:20],
        [self.logMessageTextField.trailingAnchor constraintEqualToAnchor:self.contentView.trailingAnchor constant:-20],
        [self.logMessageTextField.heightAnchor constraintEqualToConstant:50],
        
        // Send Button
        [self.sendLogButton.topAnchor constraintEqualToAnchor:self.logMessageTextField.bottomAnchor constant:24],
        [self.sendLogButton.centerXAnchor constraintEqualToAnchor:self.contentView.centerXAnchor],
        
        // Quick Logs Container
        [quickLogsContainer.topAnchor constraintEqualToAnchor:self.sendLogButton.bottomAnchor constant:40],
        [quickLogsContainer.leadingAnchor constraintEqualToAnchor:self.contentView.leadingAnchor constant:20],
        [quickLogsContainer.trailingAnchor constraintEqualToAnchor:self.contentView.trailingAnchor constant:-20],
        [quickLogsContainer.bottomAnchor constraintEqualToAnchor:self.contentView.bottomAnchor constant:-40],
        
        // Quick Logs Label
        [quickLogsLabel.topAnchor constraintEqualToAnchor:quickLogsContainer.topAnchor],
        [quickLogsLabel.leadingAnchor constraintEqualToAnchor:quickLogsContainer.leadingAnchor],
        [quickLogsLabel.trailingAnchor constraintEqualToAnchor:quickLogsContainer.trailingAnchor],
        
        // Quick Logs Stack
        [quickLogsStack.topAnchor constraintEqualToAnchor:quickLogsLabel.bottomAnchor constant:16],
        [quickLogsStack.leadingAnchor constraintEqualToAnchor:quickLogsContainer.leadingAnchor],
        [quickLogsStack.trailingAnchor constraintEqualToAnchor:quickLogsContainer.trailingAnchor],
        [quickLogsStack.bottomAnchor constraintEqualToAnchor:quickLogsContainer.bottomAnchor]
    ]];
    
    // Add tap gesture to dismiss keyboard
    UITapGestureRecognizer *tapGesture = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(dismissKeyboard)];
    [self.view addGestureRecognizer:tapGesture];
}

- (void)sendLogButtonTapped:(UIButton *)sender {
    NSString *message = self.logMessageTextField.text;
    if (message && message.length > 0) {
        // Add log with file and line information for debugging
        ConsoleLog(message);
        self.logMessageTextField.text = @"";
        [self.logMessageTextField resignFirstResponder];
        
        // Show feedback
        [self showSuccessFeedback];
    } else {
        // Show error feedback
        [self showErrorFeedback:@"Please enter a message first"];
    }
}

- (void)quickLogButtonTapped:(UIButton *)sender {
    NSString *message = sender.titleLabel.text;
    if (message) {
        // Add log with file and line information for debugging
        ConsoleLog(message);
        [self showSuccessFeedback];
    }
}

- (void)showSuccessFeedback {
    UIView *feedbackView = [[UIView alloc] init];
    feedbackView.backgroundColor = [UIColor systemGreenColor];
    feedbackView.layer.cornerRadius = 8;
    feedbackView.alpha = 0;
    [self.view addSubview:feedbackView];
    feedbackView.translatesAutoresizingMaskIntoConstraints = NO;
    
    UILabel *label = [[UILabel alloc] init];
    label.text = @"Log sent successfully!";
    label.textColor = [UIColor whiteColor];
    label.font = [UIFont systemFontOfSize:14 weight:UIFontWeightMedium];
    label.textAlignment = NSTextAlignmentCenter;
    [feedbackView addSubview:label];
    label.translatesAutoresizingMaskIntoConstraints = NO;
    
    [NSLayoutConstraint activateConstraints:@[
        [feedbackView.topAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.topAnchor constant:20],
        [feedbackView.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [feedbackView.heightAnchor constraintEqualToConstant:44],
        [feedbackView.widthAnchor constraintEqualToConstant:200],
        
        [label.centerXAnchor constraintEqualToAnchor:feedbackView.centerXAnchor],
        [label.centerYAnchor constraintEqualToAnchor:feedbackView.centerYAnchor]
    ]];
    
    [UIView animateWithDuration:0.3 animations:^{
        feedbackView.alpha = 1.0;
    } completion:^(BOOL finished) {
        [UIView animateWithDuration:0.3 delay:1.5 options:0 animations:^{
            feedbackView.alpha = 0;
        } completion:^(BOOL finished) {
            [feedbackView removeFromSuperview];
        }];
    }];
}

- (void)showErrorFeedback:(NSString *)message {
    UIView *feedbackView = [[UIView alloc] init];
    feedbackView.backgroundColor = [UIColor systemRedColor];
    feedbackView.layer.cornerRadius = 8;
    feedbackView.alpha = 0;
    [self.view addSubview:feedbackView];
    feedbackView.translatesAutoresizingMaskIntoConstraints = NO;
    
    UILabel *label = [[UILabel alloc] init];
    label.text = message;
    label.textColor = [UIColor whiteColor];
    label.font = [UIFont systemFontOfSize:14 weight:UIFontWeightMedium];
    label.textAlignment = NSTextAlignmentCenter;
    label.numberOfLines = 0;
    [feedbackView addSubview:label];
    label.translatesAutoresizingMaskIntoConstraints = NO;
    
    [NSLayoutConstraint activateConstraints:@[
        [feedbackView.topAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.topAnchor constant:20],
        [feedbackView.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [feedbackView.heightAnchor constraintGreaterThanOrEqualToConstant:44],
        [feedbackView.widthAnchor constraintEqualToConstant:250],
        
        [label.centerXAnchor constraintEqualToAnchor:feedbackView.centerXAnchor],
        [label.centerYAnchor constraintEqualToAnchor:feedbackView.centerYAnchor],
        [label.leadingAnchor constraintEqualToAnchor:feedbackView.leadingAnchor constant:12],
        [label.trailingAnchor constraintEqualToAnchor:feedbackView.trailingAnchor constant:-12]
    ]];
    
    [UIView animateWithDuration:0.3 animations:^{
        feedbackView.alpha = 1.0;
    } completion:^(BOOL finished) {
        [UIView animateWithDuration:0.3 delay:2.0 options:0 animations:^{
            feedbackView.alpha = 0;
        } completion:^(BOOL finished) {
            [feedbackView removeFromSuperview];
        }];
    }];
}

- (void)dismissKeyboard {
    [self.view endEditing:YES];
}

#pragma mark - UITextFieldDelegate

- (BOOL)textFieldShouldReturn:(UITextField *)textField {
    [textField resignFirstResponder];
    [self sendLogButtonTapped:self.sendLogButton];
    return YES;
}

@end

