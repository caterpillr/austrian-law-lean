# Semantische Prüfung: Beendigung bei Landes-Vertragsbediensteten (NÖ, OÖ, Salzburg)

Geprüft: `NOeLVBG/Beendigung`, `OoeLVBG/Beendigung`, `SbgLVBG/Beendigung`, `Grundlagen/Kuendigungstermin`,
`Fragen/VertragsbediensteteBeendigung`. Die Normtexte stammen aus dem Zwischenspeicher, das RIS wurde nicht abgefragt.
Vorgehen: zuerst Normtext, Fragen und Signaturen mit eigenen Antworten und Grenztagen, dann das Modell.

Die Antworten der Fragen (Ja, Nein, Offen) stimmen mit den eigenen Ergebnissen überein. Die Funde 2 bis 4, die Werte zu Fund 5
und den Tag in Fund 7 bestätigt ein `#eval` gegen die gebauten Module.

Keine Funde der Klasse 1 (verdrehte Ungleichung).

## Klasse 2: sachlich falsch

1. `SbgLVBG/Beendigung`, `## Befunde`, zweiter Punkt: »Weibliche Vertragsbedienstete vor dem männlichen Regelpensionsalter bleiben
   bis zum Anfall der Pension im Dienst, auch wenn die Kündigungsfrist längst abgelaufen ist.« § 66 Abs 2b und `wirksamAb` gelten nur für
   eine **auf Abs 2 Z 8 gestützte** Kündigung. Bei jedem anderen Grund endet das Dienstverhältnis mit der Frist
   (`frau_ohne_anfall` zeigt das selbst). Vorschlag: „Stützt sich die Kündigung auf Z 8, …“.

2. `OoeLVBG/Beendigung.hatZehnJahre`, ebenso lit h in `NOeLVBG/Beendigung.traegt` und Z 7 in `SbgLVBG/Beendigung.traegt`: Bei
   Dienstbeginn 29. 2. 2016 liefert `plusJahre 10` den 28. 2. 2026, davon wird noch der Vortag genommen. Die zehn Jahre gelten damit
   schon am 27. 2. 2026 als zugebracht. Gegenbeispiel: `traegt (.z7 .ja ⟨1970,1,1⟩ ⟨2016,2,29⟩ ⟨2026,2,27⟩) = .nein`, richtig wäre
   `.ja` (voll erst mit Ablauf des 28. 2., wie es `vollendeteMonate` für fehlende Tage selbst rechnet). Selten, aber ein hartes
   „nein“ am falschen Tag.

3. `NOeLVBG/Beendigung.verlustLoestAuf` und `OoeLVBG/Beendigung.verlustLoestAuf`: `verlorenAt = false` bedeutet stillschweigend
   „verloren wurde die Staatsangehörigkeit eines erfassten Landes“. Dafür gibt es keine Eingabe, und der Doc-Kommentar sagt es nicht.
   Wer eine nicht erfasste (Drittstaats-)Angehörigkeit verliert und weder die österreichische noch eine erfasste hat (etwa mit
   Nachsicht aufgenommen, in NÖ ohne Eingabe dafür), bekommt `true`, z. B. `verlustLoestAuf false ⟨false,false⟩ false false false`.
   § 63 Abs 4 Z 2 NÖ und § 55 Abs 4 Z 2 Oö. erfassen nur den Verlust der österreichischen oder einer erfassten Angehörigkeit.

## Klasse 3: überzogen oder unvollständig

4. `SbgLVBG/Beendigung.traegt` und `grundAus`, Z 4a: Die Jahresfrist des § 66 Abs 2a ist nicht Teil des Grundes.
   `grundAusAm ⟨2027,1,1⟩ false (.z4a true true false false) = some .ja`, auch wenn das Diplom vor mehr als einem Jahr vorgelegt
   wurde. Als `grundVorliegend` führt das bis `wirksam`. Das „ja“ nennt nur eine notwendige Bedingung. `z4aFristEnde` steht daneben
   und ist nirgends verbunden. Vorschlag: Frist als Eingabe des Konstruktors oder ausdrücklicher Hinweis am Doc-Kommentar.

5. `SbgLVBG/Beendigung`, `## Befunde`: „der Ersatz sinkt mit jedem Monat (`ersatz_monoton`)“. Der Satz beweist nur „wird nicht
   größer“ (`≤`). Ab 48 Monaten, unter der Schwelle und bei den Befreiungen bleibt er gleich
   (`ersatzBetrag … 48 = ersatzBetrag … 49 = 0`).

6. `NOeLVBG/Beendigung`, `## Befunde`: „Eine nicht angefochtene Kündigung oder Entlassung wird wirksam, auch wenn sie rechtsunwirksam
   war (`nach_frist_wirksam`)“. Der Satz prüft nur den Zugang am 7. 2. 2027 und entfaltet `endgueltigWirksam`. Vorschlag: Allsatz über
   `zugang` und `heute` oder „zum Beispiel“. Dasselbe Muster: `OoeLVBG`, erster Befund mit `ziffer_nie_nein_allein` (folgt direkt aus
   der Definition von `grundAus`, nicht als ausgewiesen gekennzeichnet).

## Klasse 4: kleinere Unschärfen

7. `OoeLVBG.karenzKuendigungOhneFrist`: Laut Doc-Kommentar gibt es `offen` nur, wenn der letzte Tag auf einen freien Tag fällt. Der Code
   gibt für `letzter + 1` immer `offen`, auch beim 30. 6. 2027 (Mittwoch): `karenz_grenzen` hält den 1. 7. als `offen` fest, ohne
   Lesart, die das trägt. Entweder die Lesart nennen oder `nein`.
8. `OoeLVBG.verlaengerungZulaessig`: „sechs Monate vorher“ wird von der Vereinbarung vorwärts gerechnet. Bei Ende 28. 2. 2027 gilt
   der 31. 8. 2026 als rechtzeitig (`.ja`), rückwärts gerechnet wäre der 28. 8. der letzte Tag. Am Monatsende wäre `offen` ehrlich.
   Außerdem wird `neuEnde > bisherEnde` nicht verlangt.
9. `ziffer7_genau`, Doc-Kommentar: „einen Monat früher geboren zu sein, macht den Unterschied“. Die Beispiele sind 30. 6., 1. 7. und
   2. 7. 1977, also ein bis zwei Tage.
10. `vereinbarbar_z7_z8`: „genau die Ziffern außer 7 und 8“, geprüft sind vier Konstruktoren. Entweder Allsatz (`cases`) oder
    abschwächen.
11. `NOeLVBG.anfechtungsEnde` wendet § 61 Abs 3 (Kündigung) ab 17. 8. 2021 an. Dieses Datum ist der Fassungsbeginn des § 63; § 61 gilt
    in dieser Fassung seit 17. 6. 2025, und ein Vergleich von Abs 3 mit früheren Fassungen ist nirgends vermerkt.
12. `frage_sbg_bildungskarenz`: „vorher muss es keinen Grund angeben“ und „Das hilft dort …“ sind weiter als der Satz
    (`grundAus true (.z5 true) = .nein`). Ob § 66 Abs 3a vor Ablauf der Frist des Abs 1 gar nichts bewirkt, lässt der Text offen.
13. `frage_ooe_klage` und `frage_noe_anfechtung`: Die Antworten sagen „das Modell verschiebt“ bzw. „sagt das Modell nichts“. Für
    Leserinnen und Leser besser als Rechtsaussage mit Lesart formulieren.
14. `SbgLVBG.Ende64.entlassung`: Der Konstruktor heißt laut Doc-Kommentar „Entlassung (§ 69 Abs 2)“, `ersatzBetrag` nutzt ihn auch für
    jede andere vorzeitige Auflösung.
15. Satznamen: Die vollen Namen sind eindeutig, die Kurznamen nicht: `gruende_beispiele`, `entlassungFolge_tafel`,
    `fristende_beispiele`, `urteil_beispiele`, `entlassung_beispiele`, `anfechtung_beispiele`, `ersatz_beispiele`, `ersatz_monoton`,
    `karenz_grenzen`, `klage_beispiele`, `verlust_beispiele`, `verlaengerung_grenzen`, `wochen_beispiele`. Im Bestand ist das
    verbreitet. `entlassungFolge_tafel` steht in der Zeile der Modultabelle von `OoeLVBG` und kommt auch in `NOeLVBG` vor; die
    Namensauflösung der Webseite sollte dort geprüft werden (hier nicht gebaut).

## Ohne Fund

* Fristende nach Monaten: Zugang 31. 1. 2027 ergibt 28. 2., 1. 2. ergibt 31. 3., 28. 2. ergibt 31. 3., 31. 12. ergibt 31. 1.
  Wochenfristen mit beiden Lesarten.
* Klagefristen: 7. 9. 2026 plus sechs Monate und 7. 2. 2027 plus ein Monat enden je am Montag, dem 8. 3. 2027. Die Aussetzung vom
  22. 3. bis 30. 4. 2020 liegt vor allen Stichtagssperren und wirkt sich nicht aus.
* § 60 Abs 1 lit f NÖ (Jahresende, Anspruchsmonat, Grenze 68), § 87 Abs 14 und 34 Salzburg, § 84 Abs 3 Oö., Sonderurlaub und freie
  Zeit samt Ausnahmen.

## Als wirkungslos vermerkte Abschnitte

* NÖ § 71 nachgelesen: kein Einfluss auf die modellierten Ergebnisse. Abs 10 betrifft Abfertigung, Sterbekostenbeitrag,
  Wiederaufnahme und Vertragslehrer (alte Fassungen), Abs 12 die nicht modellierte lit d.
* NÖ § 72, Oö. §§ 75 bis 83 und 85 bis 88 sowie Salzburg § 72 liegen nicht im Zwischenspeicher. Diese Einstufungen des Prüfbogens
  sind hier **nicht geprüft**.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 | Befund auf die auf § 66 Abs 2 Z 8 gestützte Kündigung eingeschränkt. |
| 2 | Neuer Baustein `zehnJahreVoll` mit Grenzbeispielen (Beginn 29. 2.); in OÖ, NÖ und Salzburg verwendet. |
| 3 | `verlustLoestAuf` (NÖ, OÖ) hat die Eingabe `verlorenErfasst`; der Verlust einer nicht erfassten Angehörigkeit löst nichts auf. Beispiele ergänzt. |
| 4 | Z 4a hat die Eingabe `binnenJahr` (§ 66 Abs 2a). |
| 5 | Befund: „wird mit keinem weiteren Monat größer“. |
| 6 | NÖ-Befund als Beispiel formuliert; die beiden „nie nein“-Sätze als ausgewiesen gekennzeichnet. |
| 7 | Lesart mit Gegenlesart am Doc-Kommentar genannt. |
| 8 | Neue Frist muss nach dem bisherigen Ende liegen; wo nur die Vorwärtsrechnung reicht, `offen`; Beispiele ergänzt. |
| 9 | Doc-Kommentar: ein Tag beim Geburtsdatum. |
| 10 | Doc-Kommentar abgeschwächt (Beispiele). |
| 11 | `anfechtungsEnde` erst ab 16. 6. 2025 (davor ist § 61 Abs 3 nicht verglichen), auch für die Entlassung. |
| 12 | Antwort sagt nur, was der Satz trägt; die Wirkung vor Fristablauf lässt der Text offen. |
| 13 | Beide Antworten als Rechtsaussage formuliert. |
| 14 | Doc-Kommentar von `Ende64.entlassung` an die Verwendung angepasst. |
| 15 | Satznamen mit Vorsatz je Land (`noeEnde_`, `ooeEnde_`, `sbgEnde_`, `termin_`). |
| zusätzlich | Suchworte der Rechtsprechungsabfrage in ‚…‘ statt „…“ (NÖ, Salzburg). |

## Abschließende Durchsicht

* § 61 Abs 2 lit f und g NÖ LVBG: „(unkündbare)“ steht im Text in Klammern; für kündbare Bedienstete ist der Grund jetzt `offen` statt `nein`
  (Lesart im Kopf, Beispiele in `noeEnde_gruende_beispiele`).
* § 64 Abs 5 Salzburger L-VBG: Dass „Kündigung (§ 66)“ auch die eigene Kündigung meint, steht jetzt als Lesart mit Gegenlesart im Kopf und in
  der Antwort von `frage_sbg_ausbildung`. Frage `frage_sbg_frau` sprachlich berichtigt.
