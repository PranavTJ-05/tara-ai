# Tara film

Play [Tara.mp4](../docs/video/Tara.mp4). Use brag.jpg for the cover and share-copy.txt for the caption.

The animated conversation illustrates the studio configuration in knowledge/knowledge.md. The document-search scene shows the optional hybrid setup using Supabase. It is separate from the example answer, which comes from the studio guidelines.

## Edit and render

Edit composition/index.html. The section IDs s0 through s6 correspond to the beats in brag-plan.md. The paused GSAP timeline drives the drawings and labels. The music is a local instrumental WAV.

With Node 24, Chrome, ffmpeg and ffprobe available, run `./render.sh` from this folder. It checks the composition and writes brag.mp4 and brag.jpg in this folder. The first frame uses the title at 2.4 seconds. If working with an older FFmpeg install, use a version with libx264 and AAC support.
