//
// TabBarController.m
// Log Catcher
//
// Created by Anonym on 06.11.25.
//

#import "TabBarController.h"
#import "Home/HomeViewController.h"
#import "Console/ConsoleViewController.h"

@implementation TabBarController

- (void)viewDidLoad {
    [super viewDidLoad];
    
    [self setupTabs];
}

- (void)setupTabs {
    // Home Tab
    HomeViewController *homeVC = [[HomeViewController alloc] init];
    UINavigationController *homeNav = [[UINavigationController alloc] initWithRootViewController:homeVC];
    homeNav.tabBarItem = [[UITabBarItem alloc] initWithTitle:@"Home" 
                                                        image:[UIImage systemImageNamed:@"house.fill"] 
                                                          tag:0];
    
    // Console Tab
    ConsoleViewController *consoleVC = [[ConsoleViewController alloc] init];
    UINavigationController *consoleNav = [[UINavigationController alloc] initWithRootViewController:consoleVC];
    consoleNav.tabBarItem = [[UITabBarItem alloc] initWithTitle:@"Console" 
                                                           image:[UIImage systemImageNamed:@"terminal.fill"] 
                                                             tag:1];
    
    // Set view controllers
    self.viewControllers = @[homeNav, consoleNav];
    
    // Configure tab bar appearance
    self.tabBar.backgroundColor = [UIColor systemBackgroundColor];
    self.tabBar.tintColor = [UIColor systemBlueColor];
    self.tabBar.unselectedItemTintColor = [UIColor secondaryLabelColor];
}

@end

