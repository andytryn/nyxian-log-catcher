//
// AppDelegate.m
// Log Catcher
//
// Created by Anonym on 06.11.25.
//

#import "AppDelegate.h"
#import "Controllers/TabBarController.h"
#import "Managers/ConsoleLogManager.h"

@implementation AppDelegate

- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
	self.window = [[UIWindow alloc] initWithFrame:[[UIScreen mainScreen] bounds]];

	TabBarController *tabBarController = [[TabBarController alloc] init];
	self.window.rootViewController = tabBarController;
	[self.window makeKeyAndVisible];

	return YES;
}

- (void)applicationWillTerminate:(UIApplication *)application {
	// Clear logs when app terminates
	[[ConsoleLogManager sharedManager] clearLogs];
}

- (void)applicationDidEnterBackground:(UIApplication *)application {
	// Clear logs when app goes to background (optional - you can remove this if you want logs to persist)
	// [[ConsoleLogManager sharedManager] clearLogs];
}

@end
