;===================================================================
; 7-segment example for Profi-5E board
;===================================================================

        include "profi_5e.inc"

        cpu     8085            ; Zielprozessor für asl festlegen
        org     8000h           ; Startadresse laut Intel-HEX-Datei

start:
        mvi     a, 01h          ; Startwert 0x01 in Akkumulator laden
loop:
        mov     l, a            ; L = A
        mov     h, a            ; H = A (HL enthält nun z. B. 0101h)
        shld    SEG_1           ; HL an Adresse 87FEh/87FFh speichern
        shld    SEG_2           ; HL an Adresse 87FCh/87FDh speichern
        shld    SEG_3           ; HL an Adresse 87FAh/87FBh speichern
        shld    SEG_4           ; HL an Adresse 87F8h/87F9h speichern
        rlc                     ; Bitmuster im Akkumulator nach links rotieren
        mov     d, a            ; Aktuelles Bitmuster in D sichern
        mvi     a, 01h          ; Parameter (01h) für Unterprogramm vorbereiten
        call    0300h           ; Unterprogramm (vermutlich Verzögerung/Ausgabe) aufrufen
        mvi     a, 40h          ; Bitmaske 0100 0000b (Bit 6) laden
        ana     d               ; Prüfen, ob Bit 6 in D gesetzt ist
        jnz     start           ; Wenn ja (nicht Null), wieder bei 01h starten
        mov     a, d            ; Gesichertes Bitmuster zurück nach A holen
        jmp     loop            ; Schleife mit rotiertem Wert fortsetzen

        ; Die restlichen 15 Bytes (8021h - 802Fh) der HEX-Datei sind 00h-Füllbytes (NOP)
        end
