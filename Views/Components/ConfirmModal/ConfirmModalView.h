//
// ConfirmModalView.h
// Log Catcher
//
// Created by Anonym on 06.11.25.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@class ConfirmModalView;

@protocol ConfirmModalViewDelegate <NSObject>
- (void)confirmModalView:(ConfirmModalView *)modal didConfirm:(BOOL)confirmed;
@end

@interface ConfirmModalView : UIView

@property (weak, nonatomic) id<ConfirmModalViewDelegate> delegate;
@property (strong, nonatomic) NSString *titleText;
@property (strong, nonatomic) NSString *messageText;
@property (strong, nonatomic) NSString *confirmButtonTitle;
@property (strong, nonatomic) NSString *cancelButtonTitle;

- (void)showInView:(UIView *)parentView;
- (void)dismiss;

@end

NS_ASSUME_NONNULL_END

