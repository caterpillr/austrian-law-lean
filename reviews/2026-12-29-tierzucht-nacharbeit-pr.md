# Semantische Prüfung: Strafparagraphen der Landes-Tierzuchtgesetze

Geprüft: `AustrianLawLean/Tierzucht/Strafrahmen.lean` und `Vergleich.lean`, die sieben Dateien `<Land>/Strafen.lean`,
`AustrianLawLean/Fragen/Tierzucht.lean` und der Befund in `site/befunde.md`. Vergleichsgrundlage: die Landesgesetze in der
Fassung vom 29. Dezember 2026 und §§ 1, 4, 8, 16, 17, 22, 26, 31, 58 VStG. Zuerst wurden die Antworten aus den Texten
allein gebildet, dann mit dem Modell verglichen. Keine Rechtsprechung neu abgefragt. Der Build wurde nicht wiederholt.

## Kurzurteil

Kein Ergebnis der sieben Strafparagraphen ist falsch. Geldstrafe (7.300 Euro), Ersatzfreiheitsstrafe (Niederösterreich
3 Wochen, sonst 2 Wochen, ab 16 höchstens 2 Wochen), Versuch (nur Salzburg, Vorarlberg, Wien), Behörden, Verfall
(Kärnten; Tirol mit Erbfehler-Samen) und Subsidiarität stimmen mit dem Wortlaut überein. Die Behörde in Salzburg steht zu
Recht offen. Ein Fund der Klasse 2 betrifft die Beschreibung einer Eingabe beim Verfall; der Rest sind Textfragen und
ungeschützte Angaben.

## Klasse 1 (falsches Ergebnis)

Keine.

## Klasse 2 (zu sicher, Voraussetzung fehlt)

**2.1 Verfall: `rechtswidrig` ist zu weit beschrieben.** `Tierzucht.pruefeVerfall` und `VerfallUmfang.rechtswidrigVerwendet`
(`Tierzucht/Strafrahmen.lean`, Zeilen 50–53 und 164–167) sprechen von „entgegen den Vorschriften“; ebenso der Befund
(„vorschriftswidrig verwendeten“). § 19 Abs 2 K-TZG 2020 und § 19 Abs 2 Tir. TZG 2019 verlangen: „entgegen den Bestimmungen
dieses Gesetzes oder von Verordnungen aufgrund dieses Gesetzes“. Gegenbeispiel: Samen, der nur gegen die Verordnung
(EU) 2016/1012 verstoßend abgegeben wird, ist nach dem Wortlaut nicht ohne Weiteres erfasst; wer die Eingabe nach dem
Kommentar mit `true` füllt, erhält `imErmessen`. Kleinste Korrektur: Beide Doc-Kommentare (und der Befund) nennen
„entgegen dem Landesgesetz oder den Verordnungen auf Grund dieses Gesetzes“ und sagen, dass ein bloßer Verstoß gegen
Unionsrecht nicht gemeint ist.

## Klasse 3 (Text, ungeschützte Angaben)

1. **`subsidiaer` wird nicht gelesen.** `Tierzucht.entfaelltWegenGericht` (`Strafrahmen.lean`, Zeile 150) gibt unabhängig
   von `r.subsidiaer` die Eingabe zurück. Kein Satz nennt das Feld; jede Änderung an ihm bliebe unbemerkt. Für die sieben
   Gesetze ist das Ergebnis richtig. Korrektur: bei `wert false` `some false` liefern und einen Satz über die Felder
   (nur Niederösterreich `wert true`) ergänzen.
2. **Weitere Felder ohne Satz:** `behoerde` in Kärnten, Niederösterreich und Tirol steht in keinem Satz und keinem
   Beispiel. Ein Satz `alle.map (·.behoerde) = […]` schützt alle sieben.
3. **Beispiele beweisen weniger als ihr Kommentar.** „nicht genannt“ wird als `≠` eines einzelnen Wertes geprüft:
   `NOeTZG/Strafen.lean` Zeile 51 (Verfall), `OoeTZG/Strafen.lean` Zeile 47 und `VlbgTZG/Strafen.lean` Zeile 52
   (Ersatzfreiheitsstrafe `≠ wert 2`), `SlbgTZG/Strafen.lean` Zeile 50 (Behörde `≠ magistrat`). Korrektur:
   `nenntWert … = false`.
4. **Frage zu Niederösterreich:** Die Antwort von `frage_noe_ersatz` nennt auch die Grenze für Jugendliche ab 16; der Satz
   prüft nur Erwachsene mit 28 Tagen. Korrektur: `.ab16 15 = .ueberschritten` mitbeweisen.
5. **Verjährung und Zusammentreffen.** Der Kopf von `Strafrahmen.lean` (Zeile 29) nennt unter „Nicht modelliert“ weder die
   Verjährung (§ 31 VStG: ein Jahr Verfolgungs-, drei Jahre Strafbarkeitsverjährung; eine Tat von 2019 gibt heute trotzdem
   `innerhalbGrenze`) noch § 22 Abs 2 VStG (mehrere Taten: Strafen nebeneinander). Der Höchstbetrag gilt je Übertretung;
   das sollte auch im Befund stehen.
6. **Unter 14.** `pruefeErsatzfreiheit` gibt für Unmündige `nichtGeregelt`, obwohl § 4 Abs 1 VStG sie für nicht strafbar
   erklärt; `pruefeGeldstrafe` und `versuchErfasst` fragen das Alter nicht. Ein Satz im Kopf genügt.
7. **Verfall wegen Erbfehlern** (Tirol) knüpft an keine Tat; der Parameter `tat` ist dort nur ein Stichtag. Das sollte im
   Doc-Kommentar von `pruefeVerfall` stehen.
8. **Mutmaßlicher Fehler im geltenden Text, nicht festgehalten:** § 26 Abs 1 lit. s Vlbg. TZG (`LVB40038695`) bedroht,
   wer den Verpflichtungen zu Embryonen-Dokumenten „gemäß § 17 Abs. 5 nachkommt“; offensichtlich fehlt „nicht“. Die
   Tatbestände sind nicht modelliert, daher ändert sich kein Ergebnis. Ein Eintrag unter `site/fehler/` mit Issue wäre nach
   den Projektregeln vorgesehen.

## Ohne Befund

* **Übergang:** Die Angaben zu anhängigen Strafverfahren (Kärnten § 21 Abs 10, Niederösterreich § 23 Abs 6, Tirol § 21
  Abs 8, Vorarlberg § 27 Abs 8; keine Regel in Oberösterreich, Salzburg, Wien) treffen zu. Taten vor dem Beginn der
  Fassung beantwortet keine Prüfung.
* **Sätze:** `geldstrafe_iff`, `ersatzHoechstTage_alle`, `ersatzfreiheit_iff`, `ersatzfreiheit_jugendlich`,
  `versuch_erfasst_iff`, `verfall_erbfehler` und `kaernten_fassungsbeginn` sagen, was ihre Kommentare sagen.
* **Als folgenlos eingestuft und nachgelesen:** § 17 Tir. TZG (vorläufige Beschlagnahme und unschädliche Beseitigung sind
  Überwachungsmaßnahmen, kein weiterer Verfall), § 20 Vlbg. TZG (Sicherstellung, ebenso; Kosten nach Art. 47 wie im Modul
  genannt), § 15 K-TZG (Landwirtschaftskammer als allgemeine Behörde; § 19 nennt für Strafen die
  Bezirksverwaltungsbehörde), ebenso § 23 Vlbg. TZG und § 15 Tir. TZG. Die Einstufung trägt.

## Erledigung

| Fund | Erledigt |
| --- | --- |
| 2.1 | Doc-Kommentare in `Strafrahmen.lean` und Befund nennen Landesgesetz und Verordnungen auf Grund dieses Gesetzes, nicht Unionsrecht allein. |
| 3.1 | `entfaelltWegenGericht` liest `subsidiaer`; bei Schweigen gilt § 22 Abs 1 VStG. |
| 3.2 | Neuer Satz `Tierzucht.behoerde_alle`. |
| 3.3 | Die vier Beispiele prüfen `nenntWert … = false`. |
| 3.4 | `frage_noe_ersatz` beweist auch die Grenze für Jugendliche ab 16. |
| 3.5, 3.6 | Kopf: Verjährung, § 22 Abs 2 VStG und Unmündige genannt; Befund „je Übertretung“. |
| 3.7 | Im Doc-Kommentar von `pruefeVerfall`. |
| 3.8 | Nicht eingetragen: Ein Eintrag unter `site/fehler/` setzt ein Issue voraus; die Tatbestände sind nicht modelliert, kein Ergebnis hängt daran. Als offene Frage im Beitragstext. |

### Nachtrag (Schlussprüfung vor dem PR)

* Auch das Burgenland und die Steiermark haben ein Tierzuchtgesetz (je von 2019). Köpfe, Fragen, Übersicht und Befund sagen jetzt, dass
  diese beiden nicht erfasst und nicht gelesen sind; „nur“ und „überall“ gelten für die sieben erfassten Länder.
