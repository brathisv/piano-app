import subprocess
import math

def generate_pitched_sound(note, octave, base_file):
    # Calculate semitones from middle octave (4)
    semitone_map = {
        'C': 0, 'Csharp': 1, 'D': 2, 'Dsharp': 3,
        'E': 4, 'F': 5, 'Fsharp': 6, 'G': 7,
        'Gsharp': 8, 'A': 9, 'Asharp': 10, 'B': 11
    }
    
    semitone_diff = (octave - 4) * 12 + semitone_map[note]
    
    # Calculate speed factor using exact formula: 2^(semitones/12)
    speed = math.pow(2, semitone_diff/12)
    speed_str = f"{speed:.6f}"
    
    output_file = f"{note}{octave}.mp3"
    web_output_file = f"web_{note}{octave}.mp3"
    
    # Use ffmpeg with precise atempo filter
    cmd = [
        'ffmpeg', '-y',  # Overwrite output files
        '-i', base_file,
        '-filter:a', f'atempo={speed_str}',
        '-acodec', 'libmp3lame',
        '-ar', '44100',
        '-ab', '192k',
        output_file
    ]
    subprocess.run(cmd)
    
    # Create web-optimized copy
    subprocess.run(['cp', output_file, web_output_file])

def main():
    notes = ['A', 'Asharp', 'B', 'C', 'Csharp', 'D', 'Dsharp', 'E', 'F', 'Fsharp', 'G', 'Gsharp']
    
    for octave in range(8):  # 0-7
        for note in notes:
            base_file = f"{note}.mp3"
            generate_pitched_sound(note, octave, base_file)

if __name__ == "__main__":
    main()