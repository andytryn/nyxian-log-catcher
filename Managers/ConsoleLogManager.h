//
// ConsoleLogManager.h
// Log Catcher
//
// Created by Anonym on 06.11.25.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

// Helper macro for easy logging with file/line/function information
#define ConsoleLog(message) [[ConsoleLogManager sharedManager] addLog:message file:__FILE__ line:__LINE__ function:__FUNCTION__]

@class ConsoleLogManager;

@protocol ConsoleLogManagerDelegate <NSObject>
@optional
- (void)consoleLogManager:(ConsoleLogManager *)manager didReceiveNewLog:(NSString *)logMessage;
@end

@interface ConsoleLogManager : NSObject

@property (weak, nonatomic) id<ConsoleLogManagerDelegate> delegate;
@property (readonly, nonatomic) NSArray<NSString *> *logs;

+ (instancetype)sharedManager;

- (void)addLog:(NSString *)logMessage;
- (void)addLog:(NSString *)logMessage file:(const char *)file line:(int)line function:(const char *)function;
- (void)clearLogs;
- (NSArray<NSString *> *)getAllLogs;

@end

NS_ASSUME_NONNULL_END

