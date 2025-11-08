//
// ConsoleLogManager.m
// Log Catcher
//
// Created by Anonym on 06.11.25.
//

#import "ConsoleLogManager.h"

@interface ConsoleLogManager ()

@property (strong, nonatomic) NSMutableArray<NSString *> *logsArray;

@end

@implementation ConsoleLogManager

+ (instancetype)sharedManager {
    static ConsoleLogManager *sharedInstance = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        sharedInstance = [[ConsoleLogManager alloc] init];
    });
    return sharedInstance;
}

- (instancetype)init {
    self = [super init];
    if (self) {
        _logsArray = [[NSMutableArray alloc] init];
    }
    return self;
}

- (NSArray<NSString *> *)logs {
    return [self.logsArray copy];
}

- (void)addLog:(NSString *)logMessage {
    [self addLog:logMessage file:NULL line:0 function:NULL];
}

- (void)addLog:(NSString *)logMessage file:(const char *)file line:(int)line function:(const char *)function {
    if (!logMessage) {
        return;
    }
    
    NSDateFormatter *formatter = [[NSDateFormatter alloc] init];
    [formatter setDateFormat:@"HH:mm:ss"];
    NSString *timestamp = [formatter stringFromDate:[NSDate date]];
    
    NSMutableString *logString = [[NSMutableString alloc] init];
    [logString appendFormat:@"[%@] ", timestamp];
    
    // Add file and line information if available
    if (file && line > 0) {
        NSString *fileName = [[NSString stringWithUTF8String:file] lastPathComponent];
        if (function) {
            NSString *functionName = [NSString stringWithUTF8String:function];
            [logString appendFormat:@"%@:%d %@ - ", fileName, line, functionName];
        } else {
            [logString appendFormat:@"%@:%d - ", fileName, line];
        }
    }
    
    [logString appendString:logMessage];
    
    // Insert at the beginning to show newest first (reverse order)
    [self.logsArray insertObject:logString atIndex:0];
    
    // Also output to NSLog for system console
    NSLog(@"%@", logMessage);
    
    // Notify delegate on main queue
    if (self.delegate && [self.delegate respondsToSelector:@selector(consoleLogManager:didReceiveNewLog:)]) {
        dispatch_async(dispatch_get_main_queue(), ^{
            [self.delegate consoleLogManager:self didReceiveNewLog:logString];
        });
    }
}

- (void)clearLogs {
    [self.logsArray removeAllObjects];
}

- (NSArray<NSString *> *)getAllLogs {
    return [self.logsArray copy];
}

@end

