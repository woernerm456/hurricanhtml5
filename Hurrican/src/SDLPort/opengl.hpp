#ifndef _OPENGL_H_
#define _OPENGL_H_

#ifdef __EMSCRIPTEN__
#include <GLES2/gl2.h>
#include <GLES2/gl2ext.h>
#define glClearDepth glClearDepthf
// Legacy fixed-function entry points emulated by -sLEGACY_GL_EMULATION,
// plus GLES3 entry points available through WebGL2:
extern "C" {
void glMatrixMode(GLenum mode);
void glLoadMatrixf(const GLfloat *m);
void glColorPointer(GLint size, GLenum type, GLsizei stride, const void *pointer);
void glVertexPointer(GLint size, GLenum type, GLsizei stride, const void *pointer);
void glTexCoordPointer(GLint size, GLenum type, GLsizei stride, const void *pointer);
void glEnableClientState(GLenum array);
void glDisableClientState(GLenum array);
void glGetTexLevelParameteriv(GLenum target, GLint level, GLenum pname, GLint *params);
}
#else
#include <epoxy/gl.h>
#endif

// Do some sanity checks
#if !defined(USE_GL1) && !defined(USE_GL2) && !defined(USE_GL3)
#error "ERROR USE_GL1/2/3 are not defined. At least one must be defined."
#elif defined(USE_GL1) && (defined(USE_GL2) || defined(USE_GL3))
#error "ERROR USE_GL1 and USE_GL2/3 are defined. Only one must be defined."
#elif defined(USE_GL2) && defined(USE_GL3)
#error "ERROR USE_GL2 and USE_GL3 are defined. Only one must be defined."
#elif defined(USE_GL1) && (defined(USE_GLES2) || defined(USE_GLES3))
#error "ERROR USE_GL1 and USE_GLES2 are defined. Replace USE_GLES2 or 3 for USE_GLES1"
#elif defined(USE_GL2) && defined(USE_GLES1)
#error "ERROR USE_GL2 and USE_GLES1 are defined. Replace USE_GLES1 for USE_GLES2"
#endif

#endif /* _OPENGL_H_ */
