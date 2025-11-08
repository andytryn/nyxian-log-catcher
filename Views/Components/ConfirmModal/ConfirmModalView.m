//
// ConfirmModalView.m
// Log Catcher
//
// Created by Anonym on 06.11.25.
//

#import "ConfirmModalView.h"

@interface ConfirmModalView ()

@property (strong, nonatomic) UIView *backgroundView;
@property (strong, nonatomic) UIView *modalView;
@property (strong, nonatomic) UILabel *titleLabel;
@property (strong, nonatomic) UILabel *messageLabel;
@property (strong, nonatomic) UIButton *cancelButton;
@property (strong, nonatomic) UIButton *confirmButton;

@end

@implementation ConfirmModalView

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    self.backgroundColor = [UIColor clearColor];
    
    // Background overlay
    self.backgroundView = [[UIView alloc] init];
    self.backgroundView.backgroundColor = [[UIColor blackColor] colorWithAlphaComponent:0.5];
    self.backgroundView.translatesAutoresizingMaskIntoConstraints = NO;
    [self addSubview:self.backgroundView];
    
    UITapGestureRecognizer *tapGesture = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(backgroundTapped)];
    [self.backgroundView addGestureRecognizer:tapGesture];
    
    // Modal container
    self.modalView = [[UIView alloc] init];
    self.modalView.backgroundColor = [UIColor systemBackgroundColor];
    self.modalView.layer.cornerRadius = 16;
    self.modalView.translatesAutoresizingMaskIntoConstraints = NO;
    [self addSubview:self.modalView];
    
    // Title Label
    self.titleLabel = [[UILabel alloc] init];
    self.titleLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.titleLabel.font = [UIFont systemFontOfSize:20 weight:UIFontWeightBold];
    self.titleLabel.textColor = [UIColor labelColor];
    self.titleLabel.textAlignment = NSTextAlignmentCenter;
    [self.modalView addSubview:self.titleLabel];
    
    // Message Label
    self.messageLabel = [[UILabel alloc] init];
    self.messageLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.messageLabel.font = [UIFont systemFontOfSize:16];
    self.messageLabel.textColor = [UIColor secondaryLabelColor];
    self.messageLabel.textAlignment = NSTextAlignmentCenter;
    self.messageLabel.numberOfLines = 0;
    [self.modalView addSubview:self.messageLabel];
    
    // Button container
    UIStackView *buttonStack = [[UIStackView alloc] init];
    buttonStack.translatesAutoresizingMaskIntoConstraints = NO;
    buttonStack.axis = UILayoutConstraintAxisHorizontal;
    buttonStack.spacing = 12;
    buttonStack.distribution = UIStackViewDistributionFillEqually;
    [self.modalView addSubview:buttonStack];
    
    // Cancel Button
    self.cancelButton = [UIButton buttonWithType:UIButtonTypeSystem];
    self.cancelButton.translatesAutoresizingMaskIntoConstraints = NO;
    [self.cancelButton setTitle:@"Cancel" forState:UIControlStateNormal];
    [self.cancelButton setTitleColor:[UIColor labelColor] forState:UIControlStateNormal];
    self.cancelButton.backgroundColor = [UIColor secondarySystemBackgroundColor];
    self.cancelButton.titleLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightSemibold];
    self.cancelButton.layer.cornerRadius = 8;
    [self.cancelButton addTarget:self action:@selector(cancelButtonTapped) forControlEvents:UIControlEventTouchUpInside];
    [buttonStack addArrangedSubview:self.cancelButton];
    
    // Confirm Button
    self.confirmButton = [UIButton buttonWithType:UIButtonTypeSystem];
    self.confirmButton.translatesAutoresizingMaskIntoConstraints = NO;
    [self.confirmButton setTitle:@"Delete" forState:UIControlStateNormal];
    [self.confirmButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    self.confirmButton.backgroundColor = [UIColor systemRedColor];
    self.confirmButton.titleLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightSemibold];
    self.confirmButton.layer.cornerRadius = 8;
    [self.confirmButton addTarget:self action:@selector(confirmButtonTapped) forControlEvents:UIControlEventTouchUpInside];
    [buttonStack addArrangedSubview:self.confirmButton];
    
    // Setup Constraints
    [NSLayoutConstraint activateConstraints:@[
        // Background
        [self.backgroundView.topAnchor constraintEqualToAnchor:self.topAnchor],
        [self.backgroundView.leadingAnchor constraintEqualToAnchor:self.leadingAnchor],
        [self.backgroundView.trailingAnchor constraintEqualToAnchor:self.trailingAnchor],
        [self.backgroundView.bottomAnchor constraintEqualToAnchor:self.bottomAnchor],
        
        // Modal
        [self.modalView.centerXAnchor constraintEqualToAnchor:self.centerXAnchor],
        [self.modalView.centerYAnchor constraintEqualToAnchor:self.centerYAnchor],
        [self.modalView.leadingAnchor constraintGreaterThanOrEqualToAnchor:self.leadingAnchor constant:40],
        [self.modalView.trailingAnchor constraintLessThanOrEqualToAnchor:self.trailingAnchor constant:-40],
        [self.modalView.widthAnchor constraintLessThanOrEqualToConstant:400],
        
        // Title
        [self.titleLabel.topAnchor constraintEqualToAnchor:self.modalView.topAnchor constant:24],
        [self.titleLabel.leadingAnchor constraintEqualToAnchor:self.modalView.leadingAnchor constant:24],
        [self.titleLabel.trailingAnchor constraintEqualToAnchor:self.modalView.trailingAnchor constant:-24],
        
        // Message
        [self.messageLabel.topAnchor constraintEqualToAnchor:self.titleLabel.bottomAnchor constant:12],
        [self.messageLabel.leadingAnchor constraintEqualToAnchor:self.modalView.leadingAnchor constant:24],
        [self.messageLabel.trailingAnchor constraintEqualToAnchor:self.modalView.trailingAnchor constant:-24],
        
        // Button Stack
        [buttonStack.topAnchor constraintEqualToAnchor:self.messageLabel.bottomAnchor constant:24],
        [buttonStack.leadingAnchor constraintEqualToAnchor:self.modalView.leadingAnchor constant:24],
        [buttonStack.trailingAnchor constraintEqualToAnchor:self.modalView.trailingAnchor constant:-24],
        [buttonStack.bottomAnchor constraintEqualToAnchor:self.modalView.bottomAnchor constant:-24],
        [buttonStack.heightAnchor constraintEqualToConstant:44]
    ]];
}

- (void)showInView:(UIView *)parentView {
    self.frame = parentView.bounds;
    self.alpha = 0;
    [parentView addSubview:self];
    
    self.titleLabel.text = self.titleText ?: @"Confirm";
    self.messageLabel.text = self.messageText ?: @"";
    [self.cancelButton setTitle:self.cancelButtonTitle ?: @"Cancel" forState:UIControlStateNormal];
    [self.confirmButton setTitle:self.confirmButtonTitle ?: @"Confirm" forState:UIControlStateNormal];
    
    self.modalView.transform = CGAffineTransformMakeScale(0.8, 0.8);
    
    [UIView animateWithDuration:0.3 animations:^{
        self.alpha = 1.0;
        self.modalView.transform = CGAffineTransformIdentity;
    }];
}

- (void)dismiss {
    [UIView animateWithDuration:0.3 animations:^{
        self.alpha = 0;
        self.modalView.transform = CGAffineTransformMakeScale(0.8, 0.8);
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
}

- (void)cancelButtonTapped {
    if (self.delegate) {
        [self.delegate confirmModalView:self didConfirm:NO];
    }
    [self dismiss];
}

- (void)confirmButtonTapped {
    if (self.delegate) {
        [self.delegate confirmModalView:self didConfirm:YES];
    }
    [self dismiss];
}

- (void)backgroundTapped {
    [self dismiss];
}

@end

