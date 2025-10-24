#import <Foundation/Foundation.h>
#import <VideoToolbox/VideoToolbox.h>

int main(int argc, char *argv[], char *envp[]) {
    @autoreleasepool {
        printf("--- VideoToolbox Link Test ---\\n");

        // If this code compiles and links, it means:
        // 1. The <VideoToolbox/VideoToolbox.h> header was found by the compiler.
        // 2. The VideoToolbox framework was found by the linker.
        
        VTDecompressionSessionRef session = NULL;
        (void)session; // This "uses" the variable, silencing the compiler warning.

        
        // We are not creating a session, just declaring a variable of its type.
        // The simple existence of this line is the test.
        
        printf("[SUCCESS] Program compiled and linked against VideoToolbox.\\n");
        printf("The type 'VTDecompressionSessionRef' is known to the compiler.\\n");
        
        // To be extra sure, we can check if a key function exists.
        // If the linker failed, this would be null.
        if (&VTDecompressionSessionCreate != NULL) {
             printf("[SUCCESS] The function 'VTDecompressionSessionCreate' is linked.\\n");
        } else {
             printf("[ERROR] The function 'VTDecompressionSessionCreate' is NOT linked.\\n");
        }

        return 0;
    }
}