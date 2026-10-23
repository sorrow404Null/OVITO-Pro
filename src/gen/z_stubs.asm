; generated: static trampolines into z_orig.dll through its import table
_TEXT SEGMENT
EXTERN __imp_adler32:QWORD
EXTERN __imp_adler32_combine:QWORD
EXTERN __imp_adler32_combine64:QWORD
EXTERN __imp_adler32_z:QWORD
EXTERN __imp_compress:QWORD
EXTERN __imp_compress2:QWORD
EXTERN __imp_compress2_z:QWORD
EXTERN __imp_compressBound:QWORD
EXTERN __imp_compressBound_z:QWORD
EXTERN __imp_compress_z:QWORD
EXTERN __imp_crc32:QWORD
EXTERN __imp_crc32_combine:QWORD
EXTERN __imp_crc32_combine64:QWORD
EXTERN __imp_crc32_combine_gen:QWORD
EXTERN __imp_crc32_combine_gen64:QWORD
EXTERN __imp_crc32_combine_op:QWORD
EXTERN __imp_crc32_z:QWORD
EXTERN __imp_deflate:QWORD
EXTERN __imp_deflateBound:QWORD
EXTERN __imp_deflateBound_z:QWORD
EXTERN __imp_deflateCopy:QWORD
EXTERN __imp_deflateEnd:QWORD
EXTERN __imp_deflateGetDictionary:QWORD
EXTERN __imp_deflateInit2_:QWORD
EXTERN __imp_deflateInit_:QWORD
EXTERN __imp_deflateParams:QWORD
EXTERN __imp_deflatePending:QWORD
EXTERN __imp_deflatePrime:QWORD
EXTERN __imp_deflateReset:QWORD
EXTERN __imp_deflateResetKeep:QWORD
EXTERN __imp_deflateSetDictionary:QWORD
EXTERN __imp_deflateSetHeader:QWORD
EXTERN __imp_deflateTune:QWORD
EXTERN __imp_deflateUsed:QWORD
EXTERN __imp_get_crc_table:QWORD
EXTERN __imp_gzbuffer:QWORD
EXTERN __imp_gzclearerr:QWORD
EXTERN __imp_gzclose:QWORD
EXTERN __imp_gzclose_r:QWORD
EXTERN __imp_gzclose_w:QWORD
EXTERN __imp_gzdirect:QWORD
EXTERN __imp_gzdopen:QWORD
EXTERN __imp_gzeof:QWORD
EXTERN __imp_gzerror:QWORD
EXTERN __imp_gzflush:QWORD
EXTERN __imp_gzfread:QWORD
EXTERN __imp_gzfwrite:QWORD
EXTERN __imp_gzgetc:QWORD
EXTERN __imp_gzgetc_:QWORD
EXTERN __imp_gzgets:QWORD
EXTERN __imp_gzoffset:QWORD
EXTERN __imp_gzoffset64:QWORD
EXTERN __imp_gzopen:QWORD
EXTERN __imp_gzopen64:QWORD
EXTERN __imp_gzopen_w:QWORD
EXTERN __imp_gzprintf:QWORD
EXTERN __imp_gzputc:QWORD
EXTERN __imp_gzputs:QWORD
EXTERN __imp_gzread:QWORD
EXTERN __imp_gzrewind:QWORD
EXTERN __imp_gzseek:QWORD
EXTERN __imp_gzseek64:QWORD
EXTERN __imp_gzsetparams:QWORD
EXTERN __imp_gztell:QWORD
EXTERN __imp_gztell64:QWORD
EXTERN __imp_gzungetc:QWORD
EXTERN __imp_gzvprintf:QWORD
EXTERN __imp_gzwrite:QWORD
EXTERN __imp_inflate:QWORD
EXTERN __imp_inflateBack:QWORD
EXTERN __imp_inflateBackEnd:QWORD
EXTERN __imp_inflateBackInit_:QWORD
EXTERN __imp_inflateCodesUsed:QWORD
EXTERN __imp_inflateCopy:QWORD
EXTERN __imp_inflateEnd:QWORD
EXTERN __imp_inflateGetDictionary:QWORD
EXTERN __imp_inflateGetHeader:QWORD
EXTERN __imp_inflateInit2_:QWORD
EXTERN __imp_inflateInit_:QWORD
EXTERN __imp_inflateMark:QWORD
EXTERN __imp_inflatePrime:QWORD
EXTERN __imp_inflateReset:QWORD
EXTERN __imp_inflateReset2:QWORD
EXTERN __imp_inflateResetKeep:QWORD
EXTERN __imp_inflateSetDictionary:QWORD
EXTERN __imp_inflateSync:QWORD
EXTERN __imp_inflateSyncPoint:QWORD
EXTERN __imp_inflateUndermine:QWORD
EXTERN __imp_inflateValidate:QWORD
EXTERN __imp_uncompress:QWORD
EXTERN __imp_uncompress2:QWORD
EXTERN __imp_uncompress2_z:QWORD
EXTERN __imp_uncompress_z:QWORD
EXTERN __imp_zError:QWORD
EXTERN __imp_zlibCompileFlags:QWORD
EXTERN __imp_zlibVersion:QWORD
zx_adler32 PROC
    jmp QWORD PTR [__imp_adler32]
zx_adler32 ENDP
zx_adler32_combine PROC
    jmp QWORD PTR [__imp_adler32_combine]
zx_adler32_combine ENDP
zx_adler32_combine64 PROC
    jmp QWORD PTR [__imp_adler32_combine64]
zx_adler32_combine64 ENDP
zx_adler32_z PROC
    jmp QWORD PTR [__imp_adler32_z]
zx_adler32_z ENDP
zx_compress PROC
    jmp QWORD PTR [__imp_compress]
zx_compress ENDP
zx_compress2 PROC
    jmp QWORD PTR [__imp_compress2]
zx_compress2 ENDP
zx_compress2_z PROC
    jmp QWORD PTR [__imp_compress2_z]
zx_compress2_z ENDP
zx_compressBound PROC
    jmp QWORD PTR [__imp_compressBound]
zx_compressBound ENDP
zx_compressBound_z PROC
    jmp QWORD PTR [__imp_compressBound_z]
zx_compressBound_z ENDP
zx_compress_z PROC
    jmp QWORD PTR [__imp_compress_z]
zx_compress_z ENDP
zx_crc32 PROC
    jmp QWORD PTR [__imp_crc32]
zx_crc32 ENDP
zx_crc32_combine PROC
    jmp QWORD PTR [__imp_crc32_combine]
zx_crc32_combine ENDP
zx_crc32_combine64 PROC
    jmp QWORD PTR [__imp_crc32_combine64]
zx_crc32_combine64 ENDP
zx_crc32_combine_gen PROC
    jmp QWORD PTR [__imp_crc32_combine_gen]
zx_crc32_combine_gen ENDP
zx_crc32_combine_gen64 PROC
    jmp QWORD PTR [__imp_crc32_combine_gen64]
zx_crc32_combine_gen64 ENDP
zx_crc32_combine_op PROC
    jmp QWORD PTR [__imp_crc32_combine_op]
zx_crc32_combine_op ENDP
zx_crc32_z PROC
    jmp QWORD PTR [__imp_crc32_z]
zx_crc32_z ENDP
zx_deflate PROC
    jmp QWORD PTR [__imp_deflate]
zx_deflate ENDP
zx_deflateBound PROC
    jmp QWORD PTR [__imp_deflateBound]
zx_deflateBound ENDP
zx_deflateBound_z PROC
    jmp QWORD PTR [__imp_deflateBound_z]
zx_deflateBound_z ENDP
zx_deflateCopy PROC
    jmp QWORD PTR [__imp_deflateCopy]
zx_deflateCopy ENDP
zx_deflateEnd PROC
    jmp QWORD PTR [__imp_deflateEnd]
zx_deflateEnd ENDP
zx_deflateGetDictionary PROC
    jmp QWORD PTR [__imp_deflateGetDictionary]
zx_deflateGetDictionary ENDP
zx_deflateInit2_ PROC
    jmp QWORD PTR [__imp_deflateInit2_]
zx_deflateInit2_ ENDP
zx_deflateInit_ PROC
    jmp QWORD PTR [__imp_deflateInit_]
zx_deflateInit_ ENDP
zx_deflateParams PROC
    jmp QWORD PTR [__imp_deflateParams]
zx_deflateParams ENDP
zx_deflatePending PROC
    jmp QWORD PTR [__imp_deflatePending]
zx_deflatePending ENDP
zx_deflatePrime PROC
    jmp QWORD PTR [__imp_deflatePrime]
zx_deflatePrime ENDP
zx_deflateReset PROC
    jmp QWORD PTR [__imp_deflateReset]
zx_deflateReset ENDP
zx_deflateResetKeep PROC
    jmp QWORD PTR [__imp_deflateResetKeep]
zx_deflateResetKeep ENDP
zx_deflateSetDictionary PROC
    jmp QWORD PTR [__imp_deflateSetDictionary]
zx_deflateSetDictionary ENDP
zx_deflateSetHeader PROC
    jmp QWORD PTR [__imp_deflateSetHeader]
zx_deflateSetHeader ENDP
zx_deflateTune PROC
    jmp QWORD PTR [__imp_deflateTune]
zx_deflateTune ENDP
zx_deflateUsed PROC
    jmp QWORD PTR [__imp_deflateUsed]
zx_deflateUsed ENDP
zx_get_crc_table PROC
    jmp QWORD PTR [__imp_get_crc_table]
zx_get_crc_table ENDP
zx_gzbuffer PROC
    jmp QWORD PTR [__imp_gzbuffer]
zx_gzbuffer ENDP
zx_gzclearerr PROC
    jmp QWORD PTR [__imp_gzclearerr]
zx_gzclearerr ENDP
zx_gzclose PROC
    jmp QWORD PTR [__imp_gzclose]
zx_gzclose ENDP
zx_gzclose_r PROC
    jmp QWORD PTR [__imp_gzclose_r]
zx_gzclose_r ENDP
zx_gzclose_w PROC
    jmp QWORD PTR [__imp_gzclose_w]
zx_gzclose_w ENDP
zx_gzdirect PROC
    jmp QWORD PTR [__imp_gzdirect]
zx_gzdirect ENDP
zx_gzdopen PROC
    jmp QWORD PTR [__imp_gzdopen]
zx_gzdopen ENDP
zx_gzeof PROC
    jmp QWORD PTR [__imp_gzeof]
zx_gzeof ENDP
zx_gzerror PROC
    jmp QWORD PTR [__imp_gzerror]
zx_gzerror ENDP
zx_gzflush PROC
    jmp QWORD PTR [__imp_gzflush]
zx_gzflush ENDP
zx_gzfread PROC
    jmp QWORD PTR [__imp_gzfread]
zx_gzfread ENDP
zx_gzfwrite PROC
    jmp QWORD PTR [__imp_gzfwrite]
zx_gzfwrite ENDP
zx_gzgetc PROC
    jmp QWORD PTR [__imp_gzgetc]
zx_gzgetc ENDP
zx_gzgetc_ PROC
    jmp QWORD PTR [__imp_gzgetc_]
zx_gzgetc_ ENDP
zx_gzgets PROC
    jmp QWORD PTR [__imp_gzgets]
zx_gzgets ENDP
zx_gzoffset PROC
    jmp QWORD PTR [__imp_gzoffset]
zx_gzoffset ENDP
zx_gzoffset64 PROC
    jmp QWORD PTR [__imp_gzoffset64]
zx_gzoffset64 ENDP
zx_gzopen PROC
    jmp QWORD PTR [__imp_gzopen]
zx_gzopen ENDP
zx_gzopen64 PROC
    jmp QWORD PTR [__imp_gzopen64]
zx_gzopen64 ENDP
zx_gzopen_w PROC
    jmp QWORD PTR [__imp_gzopen_w]
zx_gzopen_w ENDP
zx_gzprintf PROC
    jmp QWORD PTR [__imp_gzprintf]
zx_gzprintf ENDP
zx_gzputc PROC
    jmp QWORD PTR [__imp_gzputc]
zx_gzputc ENDP
zx_gzputs PROC
    jmp QWORD PTR [__imp_gzputs]
zx_gzputs ENDP
zx_gzread PROC
    jmp QWORD PTR [__imp_gzread]
zx_gzread ENDP
zx_gzrewind PROC
    jmp QWORD PTR [__imp_gzrewind]
zx_gzrewind ENDP
zx_gzseek PROC
    jmp QWORD PTR [__imp_gzseek]
zx_gzseek ENDP
zx_gzseek64 PROC
    jmp QWORD PTR [__imp_gzseek64]
zx_gzseek64 ENDP
zx_gzsetparams PROC
    jmp QWORD PTR [__imp_gzsetparams]
zx_gzsetparams ENDP
zx_gztell PROC
    jmp QWORD PTR [__imp_gztell]
zx_gztell ENDP
zx_gztell64 PROC
    jmp QWORD PTR [__imp_gztell64]
zx_gztell64 ENDP
zx_gzungetc PROC
    jmp QWORD PTR [__imp_gzungetc]
zx_gzungetc ENDP
zx_gzvprintf PROC
    jmp QWORD PTR [__imp_gzvprintf]
zx_gzvprintf ENDP
zx_gzwrite PROC
    jmp QWORD PTR [__imp_gzwrite]
zx_gzwrite ENDP
zx_inflate PROC
    jmp QWORD PTR [__imp_inflate]
zx_inflate ENDP
zx_inflateBack PROC
    jmp QWORD PTR [__imp_inflateBack]
zx_inflateBack ENDP
zx_inflateBackEnd PROC
    jmp QWORD PTR [__imp_inflateBackEnd]
zx_inflateBackEnd ENDP
zx_inflateBackInit_ PROC
    jmp QWORD PTR [__imp_inflateBackInit_]
zx_inflateBackInit_ ENDP
zx_inflateCodesUsed PROC
    jmp QWORD PTR [__imp_inflateCodesUsed]
zx_inflateCodesUsed ENDP
zx_inflateCopy PROC
    jmp QWORD PTR [__imp_inflateCopy]
zx_inflateCopy ENDP
zx_inflateEnd PROC
    jmp QWORD PTR [__imp_inflateEnd]
zx_inflateEnd ENDP
zx_inflateGetDictionary PROC
    jmp QWORD PTR [__imp_inflateGetDictionary]
zx_inflateGetDictionary ENDP
zx_inflateGetHeader PROC
    jmp QWORD PTR [__imp_inflateGetHeader]
zx_inflateGetHeader ENDP
zx_inflateInit2_ PROC
    jmp QWORD PTR [__imp_inflateInit2_]
zx_inflateInit2_ ENDP
zx_inflateInit_ PROC
    jmp QWORD PTR [__imp_inflateInit_]
zx_inflateInit_ ENDP
zx_inflateMark PROC
    jmp QWORD PTR [__imp_inflateMark]
zx_inflateMark ENDP
zx_inflatePrime PROC
    jmp QWORD PTR [__imp_inflatePrime]
zx_inflatePrime ENDP
zx_inflateReset PROC
    jmp QWORD PTR [__imp_inflateReset]
zx_inflateReset ENDP
zx_inflateReset2 PROC
    jmp QWORD PTR [__imp_inflateReset2]
zx_inflateReset2 ENDP
zx_inflateResetKeep PROC
    jmp QWORD PTR [__imp_inflateResetKeep]
zx_inflateResetKeep ENDP
zx_inflateSetDictionary PROC
    jmp QWORD PTR [__imp_inflateSetDictionary]
zx_inflateSetDictionary ENDP
zx_inflateSync PROC
    jmp QWORD PTR [__imp_inflateSync]
zx_inflateSync ENDP
zx_inflateSyncPoint PROC
    jmp QWORD PTR [__imp_inflateSyncPoint]
zx_inflateSyncPoint ENDP
zx_inflateUndermine PROC
    jmp QWORD PTR [__imp_inflateUndermine]
zx_inflateUndermine ENDP
zx_inflateValidate PROC
    jmp QWORD PTR [__imp_inflateValidate]
zx_inflateValidate ENDP
zx_uncompress PROC
    jmp QWORD PTR [__imp_uncompress]
zx_uncompress ENDP
zx_uncompress2 PROC
    jmp QWORD PTR [__imp_uncompress2]
zx_uncompress2 ENDP
zx_uncompress2_z PROC
    jmp QWORD PTR [__imp_uncompress2_z]
zx_uncompress2_z ENDP
zx_uncompress_z PROC
    jmp QWORD PTR [__imp_uncompress_z]
zx_uncompress_z ENDP
zx_zError PROC
    jmp QWORD PTR [__imp_zError]
zx_zError ENDP
zx_zlibCompileFlags PROC
    jmp QWORD PTR [__imp_zlibCompileFlags]
zx_zlibCompileFlags ENDP
zx_zlibVersion PROC
    jmp QWORD PTR [__imp_zlibVersion]
zx_zlibVersion ENDP
_TEXT ENDS
END
