import 'package:flutter/material.dart';
import 'package:minda_sales/themes/app_colors.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:video_player/video_player.dart';


class VideoPlayPage extends StatefulWidget {
   const VideoPlayPage(this.link,{super.key});

  final String link;

  @override
  State<VideoPlayPage> createState() => _VideoPlayPageState();
}

class _VideoPlayPageState extends State<VideoPlayPage> {

  late VideoPlayerController _controller;
  late Future<void> _initializeVideoPlayerFuture;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.networkUrl(
      Uri.parse(
        widget.link,
      ),
    );

    // Initialize the controller and store the Future for later use.
    _initializeVideoPlayerFuture = _controller.initialize();

    // Use the controller to loop the video.
    _controller.setLooping(true);
    _controller.play();
   // print(widget.link);
  }

  @override
  void dispose() {
    // Ensure disposing of the VideoPlayerController to free up resources.
    _controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  AppTopBar("Video"),
      body: FutureBuilder(
        future: _initializeVideoPlayerFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            // If the VideoPlayerController has finished initialization, use
            // the data it provides to limit the aspect ratio of the video.
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AspectRatio(
                  aspectRatio:
                  _controller.value.aspectRatio,
                  // Use the VideoPlayer widget to display the video.
                  child: VideoPlayer(_controller),
                ),
                // show the video progress & scrubbing by touch event on it
                VideoProgressIndicator(
                  _controller,
                  allowScrubbing: true,
                  padding: EdgeInsets.zero,
                  colors:  VideoProgressColors(
                    backgroundColor: AppColors.grey,
                    playedColor: AppColors.red,
                    bufferedColor: AppColors.grey,
                  ),
                ),
                SizedBox(height: 5.dw),
                Row(
                  children: [
                    SizedBox(width: 5.dw),
                    InkWell(
                      onTap: () {
                        if (_controller.value.isPlaying) {
                          _controller.pause();
                        } else {
                          _controller.play();
                        }
                      },
                      child: ValueListenableBuilder<VideoPlayerValue>(
                        valueListenable: _controller,
                        builder: (_, videoPlayerValue, __) {
                          return Icon(
                            videoPlayerValue.isPlaying
                                ? Icons.pause_circle_outline_rounded
                                : Icons.play_circle_outline_rounded,
                              size:35.dw,color: AppColors.black,
                          );
                        },
                      ),
                    ),
                    SizedBox(width: 5.dw),
                    InkWell(
                      onTap: () {
                        _controller
                            .seekTo(const Duration(seconds: 0));
                        _controller.pause();
                      },
                      child:  Icon(Icons.stop_circle_outlined,size: 35.dw,color: AppColors.black,),
                    ),
                    SizedBox(width: 5.dw),
                    // render duration video with current position / total video duration
                    ValueListenableBuilder<VideoPlayerValue>(
                      valueListenable: _controller,
                      builder: (_, videoPlayerValue, __) {
                        return Text(
                          "00:${videoPlayerValue.position.inMinutes.toString().padLeft(2, '0')}"
                              ":${(videoPlayerValue.position.inSeconds % 60).toString().padLeft(2, '0')}",
                          style: TextStyle(fontSize: 20.dw),
                          //style: R.styles.titleTextStyleW500S16,
                        );
                      },
                    ),
                    Text(
                      " / 00:${_controller.value.duration.inMinutes.toString().padLeft(2,"0")}"
                          ":${(_controller.value.duration.inSeconds % 60).toString().padLeft(2,"0")}",
                      style: TextStyle(fontSize: 20.dw),

                    ),
                    const Spacer(),
                    //render Volume button
                    InkWell(
                      onTap: () {
                        if (_controller.value.volume ==
                            0.0) {
                          _controller.setVolume(1.0);
                        } else {
                          _controller.setVolume(0.0);
                        }
                      },
                      child: ValueListenableBuilder<VideoPlayerValue>(
                        valueListenable: _controller,
                        builder: (_, videoPlayerValue, __) {
                          return Icon(
                            videoPlayerValue.volume == 0.0
                                ? Icons.volume_off_outlined
                                : Icons.volume_up_outlined,
                          );
                        },
                      ),
                    ),
                    SizedBox(width: 5.dw),
                  ],
                ),
              ],
            );
          } else {
            // If the VideoPlayerController is still initializing, show a
            // loading spinner.
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
        },
      ),
    );
  }
}
