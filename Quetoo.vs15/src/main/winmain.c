#define QUETOO_WINMAIN

// Special file to redirect winmain
#include "config.h"
#include "shared/shared.h"

#include <Windows.h>

#if defined(_MSC_VER)
#include <DbgHelp.h>

static HMODULE GetCurrentModule(void) {
  HMODULE hModule = NULL;
  GetModuleHandleEx(
      GET_MODULE_HANDLE_EX_FLAG_FROM_ADDRESS,
      (LPCTSTR)GetCurrentModule,
      &hModule);

  return hModule;
}

static HRESULT GenerateCrashDump(MINIDUMP_TYPE flags, EXCEPTION_POINTERS *seh) {
  HRESULT error = S_OK;

  // get the time
  SYSTEMTIME sysTime;
  GetSystemTime(&sysTime);

  // build the filename: APPNAME_COMPUTERNAME_DATE_TIME.DMP
  char path[MAX_PATH] = { 0 };
  char moduleName[MAX_PATH] = { 0 };

  const size_t len = GetModuleFileName(GetCurrentModule(), moduleName, sizeof(moduleName));
  moduleName[len] = 0;

  const char *slash = strrchr(moduleName, '\\');

  if (!slash) {
    slash = moduleName;
  } else {
    slash++;
  }

  const char *dot = strrchr(moduleName, '.');
  const size_t nameLength = dot ? (dot - slash) : strlen(slash);

  Str_Copy(moduleName, slash, nameLength + 1);

  sprintf_s(path, ARRAYSIZE(path),
            ".\\%s_%04u-%02u-%02u_%02u-%02u-%02u.dmp",
            moduleName,
            sysTime.wYear, sysTime.wMonth, sysTime.wDay,
            sysTime.wHour, sysTime.wMinute, sysTime.wSecond);

  // open the file
  HANDLE hFile = CreateFileA(path, GENERIC_READ | GENERIC_WRITE, FILE_SHARE_DELETE | FILE_SHARE_READ | FILE_SHARE_WRITE,
                             NULL, CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, NULL);

  if (hFile == INVALID_HANDLE_VALUE) {

    error = GetLastError();
    error = HRESULT_FROM_WIN32(error);
    return error;
  }

  // get the process information
  HANDLE hProc = GetCurrentProcess();
  DWORD procID = GetProcessId(hProc);

  // if we have SEH info, package it up
  MINIDUMP_EXCEPTION_INFORMATION sehInfo;
  MINIDUMP_EXCEPTION_INFORMATION *sehPtr = NULL;

  if (seh) {

    sehInfo.ThreadId = GetCurrentThreadId();
    sehInfo.ExceptionPointers = seh;
    sehInfo.ClientPointers = FALSE;
    sehPtr = &sehInfo;
  }

  // generate the crash dump
  BOOL result = MiniDumpWriteDump(hProc, procID, hFile, flags, sehPtr, NULL, NULL);

  if (!result) {
    error = (HRESULT)GetLastError();    // already an HRESULT
  }

  // close the file
  CloseHandle(hFile);

  MessageBox(NULL, PRODUCT_SHORT_NAME " has encountered an unrecoverable error. Please go to https://github.com/jdolan/quetoo/issues and file a bug report. Attach the .dmp file from the bin folder AND the " PRODUCT ".log file from %APPDATA%\\WickedOldGames\\" PRODUCT_SHORT_NAME "\\" PRODUCT_GAME "\\ — both are essential for debugging. Thank you!", "Crash!", MB_OK | MB_ICONERROR);
  exit(error);
}
#endif

#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wunreachable-code"
#if !defined(QUETOO_CONSOLE)
int CALLBACK WinMain(
    _In_ HINSTANCE hInstance,
    _In_ HINSTANCE hPrevInstance,
    _In_ LPSTR     lpCmdLine,
    _In_ int       nCmdShow
) {
#else
int main(int argc, char **argv) {
#endif
#if defined(_MSC_VER)
  __try {
#endif
    return quetoo_main(__argc, __argv);
#if defined(_MSC_VER)
  } __except (GenerateCrashDump((MINIDUMP_TYPE)(MiniDumpNormal | MiniDumpWithHandleData | MiniDumpWithDataSegs | MiniDumpWithFullMemory | MiniDumpWithoutOptionalData | MiniDumpIgnoreInaccessibleMemory), GetExceptionInformation())) {
    return 0;
  }
#endif
}
#pragma clang diagnostic pop