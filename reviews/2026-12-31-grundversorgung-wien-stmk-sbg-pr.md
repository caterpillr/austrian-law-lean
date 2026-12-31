# Review: Grundversorgung Wien, Steiermark, Salzburg, zweite Prüfung (2026-12-31)

## Vorgehen

Zuerst eigene Antworten aus den drei Gesetzestexten, den Fragen und Signaturen, dann Vergleich mit den vier Lean-Dateien, den
gespeicherten Entscheidungen und dem ersten Review. Ohne Netzzugriff; vier Gegenbeispiele mit Lean nachgerechnet.

## Befunde

1. **Klasse 1**, `containerBefreit` (§ 3 Abs 2 Sbg). Geprüft wird nur das geplante Ende, nicht, ob der Stichtag noch innerhalb
   der zwei Jahre liegt. Gegenbeispiel: `containerBefreit ⟨2027,1,1⟩ ⟨2024,3,15⟩ ⟨2026,3,15⟩ true = ja`, also „befreit“ für
   einen Container, der nach fast drei Jahren noch steht. Vorschlag: nach `Datum.plusJahre aufstellung 2` (und nach dem
   geplanten Ende) `offen` oder `nein`, mit Grenzbeispielen.
2. **Klasse 2**, `raumordnungZulaessig`, `containerBefreit` (§ 1 Abs 1, §§ 2, 3 Sbg). Flüchtlingsunterkünfte sind nur Unterkünfte
   in einer Betreuungseinrichtung des Landes oder einer vom Land beauftragten Einrichtung. Keine der beiden Funktionen hat dafür
   eine Eingabe; ein privat betriebenes Quartier ohne Auftrag erhält `ja`. Der Kopf sagt, die Begriffe würden „als Eingaben
   geführt“, das trifft nicht zu (`alsUnterkunft` in Abs 1 benennt den Auftrag auch nicht). Vorschlag: Pflichtfeld
   `fluechtlingsunterkunft`, sonst `offen`.
3. **Klasse 2**, `frage_sbg_container_zwei_jahre` und `frage_sbg_container_nach_zwei_jahren`. Beide fragen „Brauchen Sie dafür
   keine Baubewilligung?“ und antworten „Ja“ bzw. „Nein“. Auf eine verneinte Frage liest sich „Nein“ als „nein, ich brauche
   keine“, also das Gegenteil des Satzes. Vorschlag: „Sind Sie von der Baubewilligung befreit?“; im ersten Doc auch „am 15. März
   2026 bis 15. März 2028“ richtigstellen.
4. **Klasse 2**, `Gruppe.aufenthaltsrecht`, Modulkopf Wien. Das VwG Wien (25. 3. 2025, VGW-101/092/3061/2025) hält einen 2023
   zuerkannten subsidiär Schutzberechtigten nach dem „klaren Wortlaut des § 1 Abs. 3 WGVG“ für schutzbedürftig. Das Modell führt
   in Z 3 nur das Aufenthaltsrecht nach §§ 8, 15 AsylG 1997; wer die Tatsache deshalb mit `false` angibt, erhält `nein`. Die
   Entscheidung fehlt im Modul. Vorschlag: Eingabe als `Wertung` (Entsprechung nach späterem Asylrecht) und die Entscheidung
   nennen. Ebenso: Z 1 gibt ohne Vorbehalt `ja` (so auch VGW-101/032/9044/2023), Z 5 verlangt `nachAsylG1997`; den Unterschied
   im Doc erklären.
5. **Klasse 3**, `frage_wien_asyl_27_februar`. „Erhalten Sie … noch Grundversorgung? Ja.“ Bewiesen ist nur `schutzbeduerftig`.
   Hilfsbedürftigkeit (§ 1 Abs 2), Ortsbezug und „können gewährt werden“ (§ 2 Abs 1) fehlen. Der im ersten Review als erledigt
   vermerkte Vorbehalt steht nicht im Text. Vorschlag: „Gehören Sie noch zur Gruppe der Schutzbedürftigen?“.
6. **Klasse 3**, `frage_stmk_miete_familie`: Die Antwort nennt 330 Euro, der Satz beweist nur das Doppelte. `frage_sbg_ende`: „sicher
   bis einschließlich 28. Februar 2029“ ist nicht bewiesen (nur `gilt 1. 3. 2029 = offen`). Vorschlag: beide Konjunkte ergänzen.
7. **Klasse 3**, `unterbringungPasst`, Zweig `unter14`. Für ein Kind unter 14 mit akuter Abhängigkeit gibt
   `andereEinrichtung` `nein`. § 1a Abs 2 Satz 2 nennt selbst kein Alter; dass er nur ab 14 gilt, ist eine Lesart. Vorschlag:
   dort `offen` oder die Lesart im Doc nennen.
8. **Klasse 3**, `befugt` (§ 3 Abs 3 Z 5): Die Wegweisung wirkt nur beim Zweck `familienangehoeriger`. Ein weggewiesener
   Angehöriger mit `.erlaubnis` oder `.bevollmaechtigter` erhält `ja`, obwohl er die Unterkunft „nicht mehr betreten“ darf.
   Vorschlag: Wegweisung als eigener Parameter oder die Lesart nennen.
9. **Klasse 3**, `gilt` (§ 4 Sbg): Das gespeicherte RIS-Dokument LSB40027886 führt als Außerkrafttretensdatum den 28. 2. 2029.
   Das erste Review vermerkt, das sei nicht auffindbar. Vorschlag: im Kopf nennen und `gilt ⟨2029,3,1⟩` entsprechend `nein`
   oder die Abweichung begründen.
10. **Klasse 4**: `organe_niemals_unbefugt` und Doc: § 3 Abs 2 letzter Satz nennt nur das Betreten, nicht den Aufenthalt.
    „Nicht modelliert“ (Stmk) nennt das Zusatzpaket „§ 1 Z 7 lit c“, es ist lit ca. `altesEnde` ist unbenutzt, der Zweig
    `t < novelle` in `gilt` ändert nichts. `frage_stmk_fremder_eingang` betrifft einen Familienangehörigen.

## Ohne Befund

Die wörtlichen Zitate in den vier Dateien stimmen; die Höchstsätze entsprechen § 1; Viermonats- und Zweijahresgrenzen mit
Klemmregel stimmen. Als „keine Wirkung“ geführt und nachgelesen: Wien § 4 und § 5 (ohne Befund), Sbg § 1 (siehe Fund 2).

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | `containerBefreit`: nach dem geplanten Abbau `offen`; Grenzbeispiel mit dem Gegenbeispiel. |
| 2 | Pflichteingabe `fluechtlingsunterkunft` bei `raumordnungZulaessig` und `containerBefreit`, sonst `offen`; `alsUnterkunft` erklärt. |
| 3 | Beide Fragen auf „Sind Sie befreit?“ umgestellt. |
| 4 | `aufenthaltsrecht` ist eine `Wertung`; VGW-101/092/3061/2025 genannt; Unterschied Z 1 und Z 5 erklärt. |
| 5 | Frage auf die Gruppe der Schutzbedürftigen umgestellt, Hilfsbedürftigkeit und Ortsbezug genannt. |
| 6 | 330 Euro als eigenes Konjunkt; Ende der Geltung mit beiden Tagen. |
| 7 | Unter 14 mit (möglichen) besonderen Bedürfnissen: andere Einrichtung `offen`. |
| 8 | `befugt` hat den Parameter `weggewiesen`; Geltung bei anderem Zweck als Lesart genannt. |
| 9 | 1. März 2029 ist `nein` (Außerkrafttretensdatum des RIS, im Modulkopf). |
| 10 | Doc zum Betreten, „lit ca“, `altesEnde` und der wirkungslose Zweig entfernt, Frage umbenannt. |

## Nachtrag: letzte Durchsicht vor dem PR

- **Klasse 2**, `Gruppe.asylwerber`, `Gruppe.negativAbgeschlossen` (Wien): Der Kommentar sagte, § 1 Abs 3 Z 1 nenne kein bestimmtes
  Asylgesetz. Der Text nennt in Z 1 und Z 2 das Asylgesetz 1997, wie in Z 5. Beide Gruppen haben jetzt die Wertung
  `antragNachAsylG1997`; ungeklärt ist das Ergebnis `offen`. Fund 4 oben ist insoweit überholt.
- **Klasse 3**, `frage_sbg_container_zwei_jahre`: Bewiesen war nur ein Tag, die Antwort sagt „bis dahin“. Jetzt erster und letzter Tag.
- Modultabellen-Zeilen der drei Module und Einordnung der Fragenseite ergänzt.
