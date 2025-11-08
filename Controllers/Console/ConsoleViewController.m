//
// ConsoleViewController.m
// Log Catcher
//
// Created by Anonym on 06.11.25.
//

#import "ConsoleViewController.h"
#import "../../Managers/ConsoleLogManager.h"
#import "../../Views/Components/ConfirmModal/ConfirmModalView.h"

@interface ConsoleViewController () <ConsoleLogManagerDelegate, ConfirmModalViewDelegate>

@property (strong, nonatomic) UITableView *tableView;
@property (strong, nonatomic) UIButton *clearButton;
@property (strong, nonatomic) UILabel *emptyStateLabel;
@property (strong, nonatomic) NSArray<NSString *> *logs;

@end

@implementation ConsoleViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.view.backgroundColor = [UIColor systemBackgroundColor];
    self.title = @"Console";
    
    // Set delegate
    [ConsoleLogManager sharedManager].delegate = self;
    
    // Load initial logs
    self.logs = [[ConsoleLogManager sharedManager] getAllLogs];
    
    [self setupUI];
    [self updateUI];
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    
    // Refresh logs when view appears
    self.logs = [[ConsoleLogManager sharedManager] getAllLogs];
    [self.tableView reloadData];
    [self updateUI];
    
    // Scroll to top (newest logs are at the top)
    if (self.logs.count > 0) {
        NSIndexPath *firstIndexPath = [NSIndexPath indexPathForRow:0 inSection:0];
        [self.tableView scrollToRowAtIndexPath:firstIndexPath atScrollPosition:UITableViewScrollPositionTop animated:NO];
    }
}

- (void)setupUI {
    // Clear Button
    self.clearButton = [UIButton buttonWithType:UIButtonTypeSystem];
    self.clearButton.translatesAutoresizingMaskIntoConstraints = NO;
    
    UIButtonConfiguration *clearButtonConfig = [UIButtonConfiguration filledButtonConfiguration];
    clearButtonConfig.title = @"Clear All";
    clearButtonConfig.baseForegroundColor = [UIColor whiteColor];
    clearButtonConfig.baseBackgroundColor = [UIColor systemRedColor];
    clearButtonConfig.contentInsets = NSDirectionalEdgeInsetsMake(12, 20, 12, 20);
    clearButtonConfig.titleTextAttributesTransformer = ^NSDictionary<NSAttributedStringKey, id> *(NSDictionary<NSAttributedStringKey, id> *textAttributes) {
        NSMutableDictionary<NSAttributedStringKey, id> *newAttributes = [textAttributes mutableCopy];
        newAttributes[NSFontAttributeName] = [UIFont systemFontOfSize:16 weight:UIFontWeightSemibold];
        return newAttributes;
    };
    self.clearButton.configuration = clearButtonConfig;
    self.clearButton.layer.cornerRadius = 8;
    self.clearButton.clipsToBounds = YES;
    [self.clearButton addTarget:self action:@selector(clearButtonTapped:) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:self.clearButton];
    
    // Table View
    self.tableView = [[UITableView alloc] init];
    self.tableView.translatesAutoresizingMaskIntoConstraints = NO;
    self.tableView.delegate = self;
    self.tableView.dataSource = self;
    self.tableView.backgroundColor = [UIColor systemBackgroundColor];
    self.tableView.separatorStyle = UITableViewCellSeparatorStyleSingleLine;
    self.tableView.separatorInset = UIEdgeInsetsMake(0, 16, 0, 16);
    [self.tableView registerClass:[UITableViewCell class] forCellReuseIdentifier:@"LogCell"];
    [self.view addSubview:self.tableView];
    
    // Empty State Label
    self.emptyStateLabel = [[UILabel alloc] init];
    self.emptyStateLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.emptyStateLabel.text = @"No console.log yet\nGo to Home to send logs";
    self.emptyStateLabel.textAlignment = NSTextAlignmentCenter;
    self.emptyStateLabel.textColor = [UIColor secondaryLabelColor];
    self.emptyStateLabel.font = [UIFont systemFontOfSize:16];
    self.emptyStateLabel.numberOfLines = 0;
    self.emptyStateLabel.hidden = YES;
    [self.view addSubview:self.emptyStateLabel];
    
    // Setup Constraints
    [NSLayoutConstraint activateConstraints:@[
        // Clear Button
        [self.clearButton.topAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.topAnchor constant:12],
        [self.clearButton.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-16],
        [self.clearButton.heightAnchor constraintEqualToConstant:40],
        
        // Table View
        [self.tableView.topAnchor constraintEqualToAnchor:self.clearButton.bottomAnchor constant:12],
        [self.tableView.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.tableView.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.tableView.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],
        
        // Empty State Label
        [self.emptyStateLabel.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [self.emptyStateLabel.centerYAnchor constraintEqualToAnchor:self.view.centerYAnchor],
        [self.emptyStateLabel.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:40],
        [self.emptyStateLabel.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-40]
    ]];
}

- (void)updateUI {
    BOOL hasLogs = self.logs.count > 0;
    self.tableView.hidden = !hasLogs;
    self.emptyStateLabel.hidden = hasLogs;
    self.clearButton.enabled = hasLogs;
    self.clearButton.alpha = hasLogs ? 1.0 : 0.5;
}

- (void)clearButtonTapped:(UIButton *)sender {
    ConfirmModalView *modal = [[ConfirmModalView alloc] init];
    modal.delegate = self;
    modal.titleText = @"Clear All Logs";
    modal.messageText = @"Are you sure you want to delete all console.log?";
    modal.confirmButtonTitle = @"Clear";
    modal.cancelButtonTitle = @"Cancel";
    [modal showInView:self.view];
}

#pragma mark - ConfirmModalViewDelegate

- (void)confirmModalView:(ConfirmModalView *)modal didConfirm:(BOOL)confirmed {
    if (confirmed) {
        [[ConsoleLogManager sharedManager] clearLogs];
        self.logs = @[];
        [self.tableView reloadData];
        [self updateUI];
    }
}

#pragma mark - ConsoleLogManagerDelegate

- (void)consoleLogManager:(ConsoleLogManager *)manager didReceiveNewLog:(NSString *)logMessage {
    self.logs = [manager getAllLogs];
    dispatch_async(dispatch_get_main_queue(), ^{
        [self.tableView reloadData];
        [self updateUI];
        
        // Auto scroll to top (newest logs are at the top)
        if (self.logs.count > 0) {
            NSIndexPath *firstIndexPath = [NSIndexPath indexPathForRow:0 inSection:0];
            [self.tableView scrollToRowAtIndexPath:firstIndexPath atScrollPosition:UITableViewScrollPositionTop animated:YES];
        }
    });
}

#pragma mark - UITableViewDataSource

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.logs.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"LogCell" forIndexPath:indexPath];
    
    if (cell == nil) {
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:@"LogCell"];
    }
    
    NSString *logMessage = self.logs[indexPath.row];
    cell.textLabel.text = logMessage;
    cell.textLabel.font = [UIFont systemFontOfSize:14];
    cell.textLabel.numberOfLines = 0;
    cell.textLabel.textColor = [UIColor labelColor];
    cell.backgroundColor = [UIColor systemBackgroundColor];
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    
    // Alternate background color for better readability
    if (indexPath.row % 2 == 0) {
        cell.backgroundColor = [UIColor systemBackgroundColor];
    } else {
        cell.backgroundColor = [UIColor secondarySystemBackgroundColor];
    }
    
    return cell;
}

#pragma mark - UITableViewDelegate

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return UITableViewAutomaticDimension;
}

- (CGFloat)tableView:(UITableView *)tableView estimatedHeightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return 44;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    
    // Copy log to clipboard
    NSString *logMessage = self.logs[indexPath.row];
    UIPasteboard *pasteboard = [UIPasteboard generalPasteboard];
    pasteboard.string = logMessage;
    
    // Show feedback
    [self showCopyFeedback];
}

- (void)showCopyFeedback {
    UIView *feedbackView = [[UIView alloc] init];
    feedbackView.backgroundColor = [UIColor systemGreenColor];
    feedbackView.layer.cornerRadius = 8;
    feedbackView.alpha = 0;
    [self.view addSubview:feedbackView];
    feedbackView.translatesAutoresizingMaskIntoConstraints = NO;
    
    UILabel *label = [[UILabel alloc] init];
    label.text = @"Log copied to clipboard!";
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

@end

