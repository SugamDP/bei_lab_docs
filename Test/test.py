try:
    import matplotlib
    print("matplotlib is installed.")
    print("Version:", matplotlib.__version__)
except ImportError:
    print("matplotlib is NOT installed.")
