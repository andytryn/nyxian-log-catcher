//
// ConsoleViewController.h
// Log Catcher
//
// Created by Anonym on 06.11.25.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

// Forward declaration untuk mengurangi dependencies
@class ConfirmModalView;

@protocol ConfirmModalViewDelegate;

@interface ConsoleViewController : UIViewController <UITableViewDelegate, UITableViewDataSource>

// ConfirmModalViewDelegate akan di-declare di implementation file
// untuk menghindari circular dependencies

@end

NS_ASSUME_NONNULL_END

