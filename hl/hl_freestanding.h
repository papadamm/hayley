#ifndef __HL_FREESTANDING_H__
#define __HL_FREESTANDING_H__

void *memset(void *b, int c, int len);
void *memcpy(void *dst, const void *src, int n);
void *memmove(void *dst, const void *src, int n);
int memcmp(const void *s1, const void *s2, int n);

#endif /* __HL_FREESTANDING_H__ */
