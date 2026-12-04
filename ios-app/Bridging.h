//
//  Bridging.h
//  AirCard-iOS
//
//  Combines AirCard's own ObjC bridge (GrappaHelper) with the headers
//  mond's exploit code needs (worse_query, bad_query, container_list).
//

#import <Foundation/Foundation.h>
#import <CoreFoundation/CoreFoundation.h>

#import "GrappaHelper.h"

#import "Mond/Exploit/worse_query/worse_query.h"
#import "Mond/Exploit/bad_query/bad_query.h"
#import "Mond/Exploit/container_list.h"

// mond's Swift code reads its app-group entitlement via a private Security
// SPI that isn't in the public Security.h — declared exactly as mond's own
// bridging.h did, so there's no clash with the public SDK header.
typedef struct CF_BRIDGED_TYPE(id) __SecTask *SecTaskRef;

SecTaskRef _Nullable SecTaskCreateFromSelf(CFAllocatorRef _Nullable allocator) CF_RETURNS_RETAINED;

CFTypeRef _Nullable SecTaskCopyValueForEntitlement(SecTaskRef _Nonnull task, CFStringRef _Nonnull entitlement, CFErrorRef _Nullable * _Nullable error) CF_RETURNS_RETAINED;
