# Image Compression Using 2D FFT

A MATLAB-based image compression project that uses the **Two-Dimensional
Fast Fourier Transform (2D FFT)** and inverse FFT operations to compress
and reconstruct images.

## Project Overview

This project explores frequency-domain image compression by transforming
an image from the spatial domain into the frequency domain. Frequency
coefficients are selectively removed or thresholded, and the image is
then reconstructed using the inverse 2D FFT.

The workflow is applied across the RGB color channels of the input
image.

## Features

- Image compression using 2D FFT and inverse FFT.
- Block-based image-processing workflow.
- Processing of RGB color channels.
- Image padding before frequency-domain processing.
- Frequency-coefficient thresholding.
- Image reconstruction from selected frequency components.
- Pixel-value normalization after reconstruction.
- Visualization of the original and compressed images.
- Compression targeting approximately 50%, 80%, and 95%.

## Files

| File                               | Description                                                                          |
|------------------------------------|--------------------------------------------------------------------------------------|
| `fft_image_compression_basic.m`    | Basic implementation of 2D FFT-based image compression.                              |
| `fft_image_compression_advanced.m` | Advanced implementation with compression analysis and automated tolerance selection. |
| `mypicture.jpeg`                   | Source image used as input for the compression workflow.                             |

## Methodology

1.  Load the input image.
2.  Separate the image into its RGB color channels.
3.  Divide the image into blocks where applicable.
4.  Apply the 2D FFT to transform each block or channel into the
    frequency domain.
5.  Identify and threshold frequency coefficients based on the selected
    tolerance.
6.  Apply the inverse 2D FFT to reconstruct the image.
7.  Normalize pixel values to a valid image range.
8.  Generate and visualize the compressed image.
9.  Compare results for different target compression rates.

## Compression Targets

The advanced implementation selects tolerances to produce images
targeting:

- 50% compression
- 80% compression
- 95% compression

The resulting images can be visually compared to observe the
relationship between compression level and image quality.

## Requirements

- MATLAB
- Image Processing Toolbox may be required depending on the MATLAB
  functions used.
- The input image file `mypicture.jpeg`

## How to Run

1.  Open MATLAB.
2.  Place the following files in the same working directory:
    - `fft_image_compression_basic.m`
    - `fft_image_compression_advanced.m`
    - `mypicture.jpeg`
3.  Set MATLAB’s Current Folder to the project directory.
4.  Run the desired script.

``` matlab
fft_image_compression_basic
```

or:

``` matlab
fft_image_compression_advanced
```

Use the generated visualizations to inspect the reconstructed images and
compare the effects of different compression settings.

## Concepts Demonstrated

- Two-Dimensional Fast Fourier Transform
- Inverse Fast Fourier Transform
- Frequency-domain image processing
- RGB image representation
- Frequency coefficient thresholding
- Image padding
- Image reconstruction
- Pixel-value normalization
- Lossy image compression
- Visualization and comparison of compression results

## Limitations

- Compression quality depends on the selected threshold or tolerance.
- Higher compression levels may introduce visible artifacts and loss of
  image detail.
- Exact compression performance depends on the input image and
  implementation settings.
- The scripts are intended for experimentation and educational purposes.

## Author

Developed as a MATLAB image-processing project focused on
frequency-domain image compression using 2D FFT techniques.
