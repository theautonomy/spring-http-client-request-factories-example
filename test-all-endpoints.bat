@echo off
setlocal enabledelayedexpansion

set BASE_URL=http://localhost:8080
set POST_ID=1
set TEST_COUNT=0
set PASS_COUNT=0
set FAIL_COUNT=0

echo =====================================
echo Spring HTTP Client Examples Test Suite
echo =====================================
echo.
echo Base URL: %BASE_URL%
echo Test Post ID: %POST_ID%
echo.

REM Create test JSON payload
set "JSON_DATA={\"title\":\"Test Post\",\"body\":\"This is a test post\",\"userId\":1}"

echo.
echo =====================================
echo TESTING RESTTEMPLATE ENDPOINTS
echo =====================================
echo.

REM RestTemplate - GET single post
echo [TEST] RestTemplate - JDK - GET single post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/resttemplate/jdk/%POST_ID%
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] RestTemplate - Simple - GET single post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/resttemplate/simple/%POST_ID%
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] RestTemplate - Apache - GET single post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/resttemplate/apache/%POST_ID%
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] RestTemplate - Jetty - GET single post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/resttemplate/jetty/%POST_ID%
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] RestTemplate - Netty - GET single post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/resttemplate/netty/%POST_ID%
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

REM RestTemplate - GET all posts
echo [TEST] RestTemplate - JDK - GET all posts
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/resttemplate/jdk
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] RestTemplate - Simple - GET all posts
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/resttemplate/simple
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] RestTemplate - Apache - GET all posts
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/resttemplate/apache
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] RestTemplate - Jetty - GET all posts
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/resttemplate/jetty
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] RestTemplate - Netty - GET all posts
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/resttemplate/netty
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

REM RestTemplate - POST
echo [TEST] RestTemplate - JDK - POST create post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" -X POST %BASE_URL%/api/resttemplate/jdk -H "Content-Type: application/json" -d "%JSON_DATA%"
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] RestTemplate - Simple - POST create post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" -X POST %BASE_URL%/api/resttemplate/simple -H "Content-Type: application/json" -d "%JSON_DATA%"
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] RestTemplate - Apache - POST create post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" -X POST %BASE_URL%/api/resttemplate/apache -H "Content-Type: application/json" -d "%JSON_DATA%"
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] RestTemplate - Jetty - POST create post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" -X POST %BASE_URL%/api/resttemplate/jetty -H "Content-Type: application/json" -d "%JSON_DATA%"
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] RestTemplate - Netty - POST create post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" -X POST %BASE_URL%/api/resttemplate/netty -H "Content-Type: application/json" -d "%JSON_DATA%"
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo.
echo =====================================
echo TESTING WEBCLIENT ENDPOINTS
echo =====================================
echo.

REM WebClient - GET single post
echo [TEST] WebClient - Netty - GET single post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/webclient/netty/%POST_ID%
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] WebClient - Jetty - GET single post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/webclient/jetty/%POST_ID%
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] WebClient - JDK - GET single post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/webclient/jdk/%POST_ID%
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] WebClient - Apache - GET single post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/webclient/apache/%POST_ID%
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

REM WebClient - GET all posts (as list)
echo [TEST] WebClient - Netty - GET all posts
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/webclient/netty
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] WebClient - Jetty - GET all posts
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/webclient/jetty
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] WebClient - JDK - GET all posts
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/webclient/jdk
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] WebClient - Apache - GET all posts
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/webclient/apache
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

REM WebClient - GET all posts (stream)
echo [TEST] WebClient - Netty - GET all posts (stream)
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/webclient/netty/stream
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] WebClient - Jetty - GET all posts (stream)
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/webclient/jetty/stream
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] WebClient - JDK - GET all posts (stream)
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/webclient/jdk/stream
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] WebClient - Apache - GET all posts (stream)
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/webclient/apache/stream
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

REM WebClient - POST
echo [TEST] WebClient - Netty - POST create post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" -X POST %BASE_URL%/api/webclient/netty -H "Content-Type: application/json" -d "%JSON_DATA%"
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] WebClient - Jetty - POST create post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" -X POST %BASE_URL%/api/webclient/jetty -H "Content-Type: application/json" -d "%JSON_DATA%"
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] WebClient - JDK - POST create post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" -X POST %BASE_URL%/api/webclient/jdk -H "Content-Type: application/json" -d "%JSON_DATA%"
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] WebClient - Apache - POST create post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" -X POST %BASE_URL%/api/webclient/apache -H "Content-Type: application/json" -d "%JSON_DATA%"
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

REM WebClient - DELETE
echo [TEST] WebClient - Netty - DELETE post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" -X DELETE %BASE_URL%/api/webclient/netty/%POST_ID%
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] WebClient - Jetty - DELETE post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" -X DELETE %BASE_URL%/api/webclient/jetty/%POST_ID%
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] WebClient - JDK - DELETE post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" -X DELETE %BASE_URL%/api/webclient/jdk/%POST_ID%
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] WebClient - Apache - DELETE post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" -X DELETE %BASE_URL%/api/webclient/apache/%POST_ID%
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo.
echo =====================================
echo TESTING RESTCLIENT ENDPOINTS
echo =====================================
echo.

REM RestClient - GET single post
echo [TEST] RestClient - JDK - GET single post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/restclient/jdk/%POST_ID%
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] RestClient - Simple - GET single post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/restclient/simple/%POST_ID%
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] RestClient - Apache - GET single post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/restclient/apache/%POST_ID%
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] RestClient - Jetty - GET single post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/restclient/jetty/%POST_ID%
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] RestClient - Netty - GET single post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/restclient/netty/%POST_ID%
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

REM RestClient - GET all posts
echo [TEST] RestClient - JDK - GET all posts
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/restclient/jdk
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] RestClient - Simple - GET all posts
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/restclient/simple
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] RestClient - Apache - GET all posts
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/restclient/apache
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] RestClient - Jetty - GET all posts
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/restclient/jetty
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] RestClient - Netty - GET all posts
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/restclient/netty
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

REM RestClient - POST
echo [TEST] RestClient - JDK - POST create post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" -X POST %BASE_URL%/api/restclient/jdk -H "Content-Type: application/json" -d "%JSON_DATA%"
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] RestClient - Simple - POST create post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" -X POST %BASE_URL%/api/restclient/simple -H "Content-Type: application/json" -d "%JSON_DATA%"
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] RestClient - Apache - POST create post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" -X POST %BASE_URL%/api/restclient/apache -H "Content-Type: application/json" -d "%JSON_DATA%"
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] RestClient - Jetty - POST create post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" -X POST %BASE_URL%/api/restclient/jetty -H "Content-Type: application/json" -d "%JSON_DATA%"
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] RestClient - Netty - POST create post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" -X POST %BASE_URL%/api/restclient/netty -H "Content-Type: application/json" -d "%JSON_DATA%"
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

REM RestClient - PUT
echo [TEST] RestClient - JDK - PUT update post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" -X PUT %BASE_URL%/api/restclient/jdk/%POST_ID% -H "Content-Type: application/json" -d "%JSON_DATA%"
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] RestClient - Simple - PUT update post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" -X PUT %BASE_URL%/api/restclient/simple/%POST_ID% -H "Content-Type: application/json" -d "%JSON_DATA%"
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] RestClient - Apache - PUT update post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" -X PUT %BASE_URL%/api/restclient/apache/%POST_ID% -H "Content-Type: application/json" -d "%JSON_DATA%"
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] RestClient - Jetty - PUT update post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" -X PUT %BASE_URL%/api/restclient/jetty/%POST_ID% -H "Content-Type: application/json" -d "%JSON_DATA%"
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] RestClient - Netty - PUT update post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" -X PUT %BASE_URL%/api/restclient/netty/%POST_ID% -H "Content-Type: application/json" -d "%JSON_DATA%"
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

REM RestClient - DELETE
echo [TEST] RestClient - JDK - DELETE post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" -X DELETE %BASE_URL%/api/restclient/jdk/%POST_ID%
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] RestClient - Simple - DELETE post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" -X DELETE %BASE_URL%/api/restclient/simple/%POST_ID%
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] RestClient - Apache - DELETE post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" -X DELETE %BASE_URL%/api/restclient/apache/%POST_ID%
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] RestClient - Jetty - DELETE post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" -X DELETE %BASE_URL%/api/restclient/jetty/%POST_ID%
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] RestClient - Netty - DELETE post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" -X DELETE %BASE_URL%/api/restclient/netty/%POST_ID%
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo.
echo =====================================
echo TESTING HTTP INTERFACE ENDPOINTS
echo =====================================
echo.

REM HTTP Interface - RestClient
echo [TEST] HTTP Interface - RestClient JDK - GET single post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/httpinterface/restclient/jdk/%POST_ID%
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] HTTP Interface - RestClient Simple - GET single post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/httpinterface/restclient/simple/%POST_ID%
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] HTTP Interface - RestClient Apache - GET single post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/httpinterface/restclient/apache/%POST_ID%
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] HTTP Interface - RestClient Jetty - GET single post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/httpinterface/restclient/jetty/%POST_ID%
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] HTTP Interface - RestClient Netty - GET single post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/httpinterface/restclient/netty/%POST_ID%
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] HTTP Interface - RestClient JDK - GET all posts
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/httpinterface/restclient/jdk
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] HTTP Interface - RestClient Simple - GET all posts
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/httpinterface/restclient/simple
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] HTTP Interface - RestClient Apache - GET all posts
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/httpinterface/restclient/apache
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] HTTP Interface - RestClient Jetty - GET all posts
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/httpinterface/restclient/jetty
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] HTTP Interface - RestClient Netty - GET all posts
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/httpinterface/restclient/netty
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

REM HTTP Interface - WebClient
echo [TEST] HTTP Interface - WebClient Netty - GET single post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/httpinterface/webclient/netty/%POST_ID%
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] HTTP Interface - WebClient Jetty - GET single post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/httpinterface/webclient/jetty/%POST_ID%
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] HTTP Interface - WebClient Netty - GET all posts
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/httpinterface/webclient/netty
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] HTTP Interface - WebClient Jetty - GET all posts
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" %BASE_URL%/api/httpinterface/webclient/jetty
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

REM HTTP Interface - POST
echo [TEST] HTTP Interface - RestClient JDK - POST create post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" -X POST %BASE_URL%/api/httpinterface/restclient/jdk -H "Content-Type: application/json" -d "%JSON_DATA%"
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] HTTP Interface - RestClient Simple - POST create post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" -X POST %BASE_URL%/api/httpinterface/restclient/simple -H "Content-Type: application/json" -d "%JSON_DATA%"
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] HTTP Interface - RestClient Apache - POST create post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" -X POST %BASE_URL%/api/httpinterface/restclient/apache -H "Content-Type: application/json" -d "%JSON_DATA%"
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] HTTP Interface - RestClient Jetty - POST create post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" -X POST %BASE_URL%/api/httpinterface/restclient/jetty -H "Content-Type: application/json" -d "%JSON_DATA%"
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] HTTP Interface - RestClient Netty - POST create post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" -X POST %BASE_URL%/api/httpinterface/restclient/netty -H "Content-Type: application/json" -d "%JSON_DATA%"
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] HTTP Interface - WebClient Netty - POST create post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" -X POST %BASE_URL%/api/httpinterface/webclient/netty -H "Content-Type: application/json" -d "%JSON_DATA%"
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo [TEST] HTTP Interface - WebClient Jetty - POST create post
set /a TEST_COUNT+=1
curl -s -o nul -w "Status: %%{http_code}\n" -X POST %BASE_URL%/api/httpinterface/webclient/jetty -H "Content-Type: application/json" -d "%JSON_DATA%"
if !errorlevel! equ 0 (set /a PASS_COUNT+=1) else (set /a FAIL_COUNT+=1)
echo.

echo.
echo =====================================
echo TEST SUMMARY
echo =====================================
echo Total Tests: %TEST_COUNT%
echo Passed: %PASS_COUNT%
echo Failed: %FAIL_COUNT%
echo =====================================
echo.

endlocal
