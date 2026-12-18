//
//  NetworkToastPlugin.m
//  JSNetwork
//
//  Created by jiasong on 2020/4/19.
//  Copyright © 2020 jiasong. All rights reserved.
//

#import "NetworkToastPlugin.h"
#import <JSNetwork/JSNetworkResponseProtocol.h>
#import <JSNetwork/JSNetworkRequestProtocol.h>
#import <JSNetwork/JSNetworkInterfaceProtocol.h>

@implementation NetworkToastPlugin

- (void)requestWillStart:(id<JSNetworkInterfaceProtocol>)interface {
    dispatch_async(dispatch_get_main_queue(), ^{
        NSLog(@"正在请求");
    });
}

- (void)requestDidStop:(id<JSNetworkInterfaceProtocol>)interface {
     dispatch_async(dispatch_get_main_queue(), ^{
           if (!interface.response.error) {
               NSLog(@"请求成功！");
           } else {
               NSLog(@"%@", interface.response.error.localizedDescription);
           }
       });
}

@end
