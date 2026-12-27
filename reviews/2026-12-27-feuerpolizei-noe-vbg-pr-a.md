# Review: NÖ FG 2015 (§§ 7 bis 13, 17 bis 21, 85) und Vorarlberger Feuerpolizeiordnung

Inoffiziell, keine Rechtsauskunft.

Geprüft gegen die Texte in `.ris-cache` (ohne neue RIS- oder Webabfragen). Kein Build.

1. **K1** `NOeFwG/Rauchfang.lean`, `ausbrennenJetzt`: Liegt kein Grund nach § 19 Abs 1 vor, ist das Ergebnis `offen`, auch bei
   Dunkelheit, starkem Wind oder Trockenheit. § 19 Abs 2: „Das Ausbrennen ist verboten , wenn damit eine erhöhte Brandgefahr
   verbunden ist“, ohne Bezug auf den Grund. Vorschlag: zuerst das Verbot auswerten (steht es fest: `nein`), erst dann ohne
   Grund `offen`; dazu ein Beispiel „kein Grund, dunkel“. Docstring-Klammer „`none` der inneren Stufe als `offen`“ streichen.
2. **K1** `NOeFwG/Brandverhuetung.lean`, `lagerungZulaessig` und `lagerung_kleinflaeche`: Ein kleines Strohlager neben dem
   Haus ergibt `some true`; der Docstring sagt „Bis 10 m² braucht es keine Abstände“. § 10 Abs 2: Getreide, Heu, Stroh und
   Flachs „dürfen nur dann im Freien gelagert werden, wenn“ sie 100 m von Bauwerken entfernt sind usw., ohne Flächengrenze.
   Vorschlag: Eingabe `erntegut` (dann auch die Abstände des Abs 2 verlangen, das Verhältnis zu Abs 1 sonst `offen`) oder
   mindestens Funktion und Satz ausdrücklich auf Material ohne Erntegut beschränken (Docstring und Hypothese).
3. **K3** `NOeFwG/Brandverhuetung.lean`, `dekorationZulaessig`: Die Voraussetzung „in Räumen für Veranstaltungen gemäß § 1
   NÖ Veranstaltungsgesetz“ (§ 8 Abs 1) fehlt als Eingabe. Für ein privates Wohnzimmer liefert die Funktion `nein`.
   Vorschlag: Feld `veranstaltungsraum`; bei `false` eigener Ausgang oder `none`.
4. **K2** `VbgFwG/Reinigung.lean`, `ausbrennenZulaessig`: `!noetig` gibt ein festes `nein`. § 4 Abs 1 ist ein Gebot
   („sind, wenn es nötig ist und ihr baulicher Zustand es gestattet, … auszubrennen“), kein „nur wenn“. Für Niederösterreich
   gibt das Modell im gleichen Fall `offen`. Vorschlag: Wind/Trockenheit `nein`, sonst ohne Nötigkeit `offen`; beim nicht
   gestattenden Zustand `nein` nur als benannte Lesart.
5. **K2** `NOeFwG/Strafen.lean`, `verwirklicht`, `.mitwirkung`: Ohne Ankündigung „nach § 15 Abs 1“ und ohne Bescheid kommt
   immer `false`. Für die anlassbezogene Beschau (§ 14 Abs 2) ordnet das Gesetz nur „§ 15 Abs. 2 ist sinngemäß anzuwenden“
   an, nicht die Zweimonatsfrist des Abs 1; der Bescheid nach § 16 Abs 2 ergeht nur „erforderlichenfalls“. Vorschlag: Eingabe
   `anlassbezogen`; dann ohne Bescheid bei Verletzung `none`.
6. **K3** `NOeFwG/Strafen.lean`, `Tat.kehren`: `.kehren false false false` ist strafbar, auch wenn der Eigentümer lösbare
   Verbindungsstücke oder einen raumluftabhängigen Ofen selbst gekehrt hat, was § 17 Abs 2 erlaubt. Vorschlag: im Docstring
   festlegen, dass die Eingabe nur Arbeiten meint, für die der Rauchfangkehrer nötig ist, oder Eingabe `selbstErlaubt`.
7. **K3** `NOeFwG/Rauchfang.lean`, `mangelAnzeige`: Eine noch laufende Frist lässt sich nicht ausdrücken;
   `inFristBehoben = false` ergibt dann „anzeigen“. § 15 Abs 2: „nicht innerhalb einer … angemessenen Frist behoben
   wurden“. Vorschlag: Eingabe `fristAbgelaufen` wie bei `Tat.mangel`.
8. **K2** `VbgFwG/Reinigung.lean`, `schriftlicheMeldungAn`: `none` heißt zugleich „keine schriftliche Meldung nötig“ und
   „Stand vor 2005 nicht modelliert“. Vorschlag: Konstruktor `keine` in `Meldestelle`, `none` nur vor `giltAb`.
9. **K4** `Fragen/Feuerpolizei.lean`, `rauch_ohne_einsatz`: „Nein“ neben „der Versuch ist strafbar“ ist für Laien
   widersprüchlich. Wer mit Vorsatz einen unnötigen Einsatz auslösen will, kann wegen Versuchs (§ 58 Abs 3) strafbar sein.
   Vorschlag: „Nein, wenn Sie keinen Einsatz auslösen wollten; …“.
10. **K4** `Fragen/Feuerpolizei.lean`: Die Antwort zu `installateur_gas` beginnt nicht mit Ja/Nein/Offen („Die
    Gasfeuerstätte selbst ja“); Vorschlag „Ja, die Gasfeuerstätte selbst, wenn …“. In `stillgelegter_kessel` und
    `selbst_kehren` (ebenso `auto_im_weg`, `feuerloescher_wohnhaus`) nennen Frage und Antwort das Land nur als Kürzel
    „NÖ FG“; Vorschlag „in Niederösterreich“ ergänzen.

Ohne Fund geprüft: Grenztage zu `unbenuetztOhnePflicht`, `terminRechtzeitigBekannt`, `brandberichtRechtzeitig`; die Z 6 alt
und neu am 21./22. 8. 2017; die Aufzählungen in `VbgFwG/Strafen.lean`. Stichprobe „ohne Wirkung“: NÖ § 1, § 6 (keine
Strafe in § 85) und § 20 (Unterschriftspflicht in Abs 2, keine Strafe in § 85) sind vertretbar.
Die Rechtsprechungszitate wurden nicht nachgeprüft.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Behoben: `ausbrennenJetzt` wertet das Verbot zuerst aus; feststehende erhöhte Brandgefahr ergibt `nein`, auch ohne Grund. Satz und Beispiel dazu. |
| 2 | Behoben: Eingabe `erntegut`; `lagerungZulaessig` gibt für Erntegüter `none`, der Satz zur Kleinfläche setzt anderes Material voraus. |
| 3 | Behoben: Eingabe `veranstaltungsraum`, sonst `none`. |
| 4 | Behoben: ohne Nötigkeit `offen`; `nein` beim nicht gestattenden Zustand als Lesart im Kopf. |
| 5 | Behoben: Eingabe `ausserRegel`; ohne Ankündigung und Bescheid `none`. |
| 6 | Behoben: Die Eingabe von Z 7 meint nur Arbeiten, für die der Rauchfangkehrer nötig ist (Docstring). |
| 7 | Behoben: Eingabe `fristAbgelaufen` in `mangelAnzeige`. |
| 8 | Behoben: Ausgang `keine`; `none` nur noch vor dem 2. Jänner 2005. |
| 9, 10 | Behoben in den Fragen. |

## Nachprüfung

Funde 1 bis 8 und 10 sind gelöst; in den geänderten Modulen kein neues festes Ja oder Nein aus Schweigen gefunden (ohne Build).

* **Offen, K4** (Fund 9), `Fragen/Feuerpolizei.lean`, `rauch_ohne_einsatz`: „Nein, wenn Sie keinen Feuerwehreinsatz auslösen
  wollten“ widerspricht dem nächsten Satz („oder das in Kauf nimmt“). Vorschlag: „Nein, wenn Sie einen Einsatz weder auslösen
  wollten noch in Kauf genommen haben: …“.
