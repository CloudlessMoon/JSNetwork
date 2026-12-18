//
//  CNodeAPI.m
//  JSNetwork
//
//  Created by jiasong on 2020/4/18.
//  Copyright © 2020 jiasong. All rights reserved.
//

#import "CNodeAPI.h"
#import "NetworkResponse.h"
#import <JSNetwork/JSNetworkConfig.h>

@implementation CNodeAPI

- (NSString *)baseURLString {
    return @"https://cnodejs.org/api";
}

- (NSString *)requestURLString {
    return @"/v1?test=1111&zzz={中文}&xxxx=%E4%B8%AD%E6%96%87&yyyy=+86-186&mmm=@69875456";
}

- (NSArray<NSString *> *)requestPaths {
    return @[@"topics"];
}

- (NSSet<NSString *> *)ignoreGlobalParameterForKeys {
    return [NSSet setWithArray:@[@"other"]];
}

- (NSURLRequestCachePolicy)requestCachePolicy {
    return NSURLRequestReloadIgnoringCacheData;
}

@end
