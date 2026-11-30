#include <cstdarg>
#include <cstddef>

// This FreeGLUT archive calls the older CRT entry point. Forward it to UCRT's
// equivalent va_list function, which retains the same truncation behavior.
extern "C" int __cdecl _vsnprintf(char*, std::size_t, const char*, std::va_list);

extern "C" int __cdecl _snprintf(char* buffer, std::size_t size, const char* format, ...) {
    std::va_list arguments;
    va_start(arguments, format);
    int result = _vsnprintf(buffer, size, format, arguments);
    va_end(arguments);
    return result;
}
