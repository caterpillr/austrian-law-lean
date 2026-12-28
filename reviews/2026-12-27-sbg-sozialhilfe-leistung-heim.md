# Review: Salzburger Sozialhilfegesetz (Anspruch, Richtsätze, Heim, Rückerstattung, Kostentragung), 27. 12. 2026

Gesetzesnummer 10000242. Kein Mensch hat die rechtliche Richtigkeit geprüft.

## Umfang

`SbgSHG/Leistungsanspruch.lean`, `SbgSHG/Richtsatz.lean`, `SbgSHG/Heim.lean`, `SbgSHG/Rueckerstattung.lean`, `SbgSHG/Kostentragung.lean`, `Fragen/SozialhilfeSalzburg.lean`.

## Methode

Zuerst Gesetzestext (§§ 5 bis 8, 12, 12a, 17, 40, 41, 49, 50, 58 bis 61 und die Übergangsartikel, geltende und frühere Fassungen) und eigene Antworten auf die Fragen und Grenztage, dann Vergleich mit den Modulen. Zusätzliche Fassungen von §§ 6, 12 und 50 im RIS abgefragt. Die Abfrage der Rechtssätze zu § 40 wurde wiederholt (2 Treffer, keiner zu den gerechneten Sätzen, wie im Modul angegeben). Nicht gebaut, keine Beweise neu geprüft.

## Funde

Klassen: 1 falsches Rechtsergebnis, 2 fehlende Bedingung oder irreführend, 3 kleiner, 4 Prosa.

| Nr. | Klasse | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|---|
| 1 | 1 | `Leistungsanspruch`, `andereHilfe`, `andere_hilfe_grenzen`, `Lage.keineHilfeVonAnderen` | Freiwillige, tatsächlich erbrachte Hilfe schließt laut Modell nicht aus. § 6 Abs 1 verlangt aber, dass der Hilfesuchende den Bedarf „auch nicht von anderen Personen oder Einrichtungen erhält“, ohne Rechtsgrund. VwGH 24. 10. 2017, Ra 2017/10/0107 (zu § 6): maßgeblich ist die tatsächliche Deckung, ob Dritte freiwillig leisten, ist egal. § 7 ist ein zusätzlicher Ausschluss; ausgenommen bleiben freie Wohlfahrtspflege und Familienförderung des Landes. | Tatsächlich geleistet (außer Wohlfahrt und Familienförderung) schließt ohne Rechtsgrund aus; der Rechtsgrund zählt nur für die bloß durchsetzbare Forderung. Ra 2017/10/0107 aufnehmen. |
| 2 | 1 | `Richtsatz`, `kategorie`, `gruppenNachWortlaut`, Kopf | Lebensgefährte führt immer zu `haupt`. VwGH 2001/11/0075 (X08), im Kopf als Beleg angeführt, sagt: Die Bemessung nach den Sätzen für Haupt- und Mitunterstützte „voraussetzt, dass auch der Lebensgefährte hilfebedürftig ist“. Der Kopf gibt den Rechtssatz ohne diese Bedingung wieder. | Eingabe „Lebensgefährte hilfebedürftig“; ohne sie zählt er nicht. Beispiel in beide Richtungen, Kopf berichtigen. |
| 3 | 1 | `Rueckerstattung`, `strafrahmen` | Für jeden Tattag vor dem 18. 7. 2020 höchstens 2 200 Euro. Bis 31. 12. 2001 lautete § 50 Abs 5 auf Geld bis 30 000 S oder Arrest bis drei Monate (Fassung zum 1. 6. 2000; § 58 Abs 1: 2 200 Euro und zwei Wochen ab 1. 1. 2002). | Vor dem 1. 1. 2002 `none` oder eigener Ausgang; Grenztage als Beispiele. |
| 4 | 2 | `Leistungsanspruch`, `abNovember2022`, `anspruch`, `fassungen_grenze`, Kopf | Abs 3 Z 6 und die Ausnahme in Abs 4 gelten seit 1. 10. 2022 (LGBl. Nr. 116/2022, § 61 Abs 16; Fassung zum 1. 10. 2022 enthält beides). Die Aussage „Vor dem 1. November 2022 fehlte die Z 6“ ist falsch, Oktober 2022 wird unnötig `offen`. Am 1. 11. 2022 kam nur die Z 6 des Grundversorgungsgesetzes in Abs 4 Z 3 dazu. | Grenze 1. 10. 2022; `schutzbeduerftig` für Oktober 2022 ohne die Z 6 beschreiben; Kopf berichtigen. |
| 5 | 2 | `Leistungsanspruch`, `ausschluss`, `Lage.visumOhneAbs3`, `anspruch_beispiele` | Das Beispiel schließt eine österreichische Person wegen Visumseinreise oder als schutzbedürftigen Fremden aus. Abs 4 Z 2 setzt voraus, dass Abs 3 nicht erfüllt ist, Z 3 einen Fremden. `anspruch` erreicht `ausschluss` erst, wenn Abs 3 erfüllt ist, das Feld `visumOhneAbs3` widerspricht dort also immer den anderen Eingaben. | Z 2 aus Einreise und `gleichgestelltZ1bis5` ableiten; Abs 4 nicht auf `oesterreich` anwenden; Beispiele mit passendem Status. |
| 6 | 2 | `Heim`, `aufnahme`, Abschnitt `## Rechtsprechung` | Der Kopf nennt zweimal eine Eingabe `tatsaechlichUntergebracht` in `aufnahme` (VwGH 2008/10/0302, 2000/11/0248). Diese Eingabe gibt es nicht. | Eingabe ergänzen (Anspruch knüpft an tatsächliche Unterbringung an) oder ehrlich unter `## Nicht modelliert` führen. |
| 7 | 2 | `Heim`, `investitionsHoechstbetrag` | § 58 Abs 6: § 17 Abs 7 in der Fassung LGBl. Nr. 10/2002 gilt nicht für private Heime, die am 1. 1. 2002 in Betrieb standen. Das Modell gibt für jedes Heim 3,65 bzw. 4,40 Euro. Ob die Ausnahme die späteren Fassungen des Abs 7 erfasst, sagt der Text nicht. | Eingabe zum Heim; für solche Heime `none`, Lesarten im Kopf nennen. |
| 8 | 2 | `Kostentragung`, `beitrag`, `promille` | § 61 Abs 18: Für Tageszentren nach § 22 Abs 3 beträgt der Beitrag nach § 40 Abs 4 für Kosten des Jahres 2023 nur 25 vH. Weder gerechnet noch als nicht modelliert genannt; das Modell ergibt 50 vH. | Ausnahme als Eingabe oder eigene Funktion mit Beispiel 2023/2024. |
| 9 | 2 | `Kostentragung`, `promille`, `beitrag_stufen` | Art II Abs 6 zu LGBl. Nr. 28/1995: § 40 Abs 4 gilt ab 1. 1. 1995, für frühere Jahre das alte Recht. `promille 1990 = 650`. | Vor 1995 `none`. |
| 10 | 2 | `Richtsatz`, `hoechstaufwand` | Art II Abs 4 zu LGBl. Nr. 28/1995: Für Bezieher und bestimmte Wohnungen zum 1. 1. 1995 galt das alte Recht bis 31. 12. 1996. Das Modell rechnet ab 1. 4. 1995 für alle und nennt die Regel nicht. | Eingabe „Altfall“ oder vor 1997 nur mit dieser Annahme im Kopf. |
| 11 | 2 | `Richtsatz`, `sonderzahlung` | § 12 Abs 6 verlangt „monatlich wiederkehrende“ Geldleistungen. Der Docstring nennt die Bedingung, die Funktion hat keine Eingabe dafür; eine einmalige Hilfe ergibt eine Sonderzahlung. | Eingabe `wiederkehrend`. |
| 12 | 2 | `Fragen`, `sonderzahlung_alleinstehend` | Die Frage setzt Anspruch „ab Juli“ 2011 voraus, die Antwort nennt 232,25 Euro im September „wenn die Hilfe vorher drei Monate geleistet wurde“. Ab Juli sind das bis September höchstens drei Monate erst bei einem Stichtag Ende September, den das Gesetz nicht nennt; im Regelfall ist erst Dezember sicher. Der Satz rechnet zudem mit 2010 statt 2011. | Frage auf Dezember 2011 oder „seit Jänner“ umstellen und mit 2011 rechnen. |
| 13 | 3 | `Fragen`, `erkennen_muessen` | „Ja“ ohne Hinweis, dass nach § 50 Abs 3 Teilbeträge bewilligt und die Rückerstattung ganz nachgesehen werden kann. | Satz in der Antwort ergänzen. |
| 14 | 3 | `Heim`, `gleicheObergrenzen` | Abs 10b weicht von Abs 10 Z 4 ab, der bei Erweiterungen erst über 10 vH greift. Bei 5 neuen von 100 Betten und nicht erfüllten Richtlinien sagt `some false` „nicht dieselben Obergrenzen“, obwohl Z 4 gar nicht gilt. | Bis 10 vH eigener Ausgang „Abs 10 nicht anwendbar“. |
| 15 | 3 | `Leistungsanspruch`, `anspruch` (`bedarfGedeckt`) | § 3: Hilfe ist auch vorbeugend bei drohender Notlage und zur Sicherung des Erfolgs fortzusetzen. Das Modell sagt ohne Hinweis „Bedarf gedeckt“; § 3 steht nicht unter `## Nicht modelliert`. Dasselbe gilt für § 2 Abs 1 letzter Satz (Mitteleinsatz darf die Notlage nicht verschlechtern) bei `hilfeHoechstens`. | Unter `## Nicht modelliert` nennen. |
| 16 | 3 | `Leistungsanspruch`, `anspruch` | Die Prüfung `artikel50` vor 17. 7. 2026 steht vor Ort und SUG: Wer nicht in Salzburg ist oder Sozialunterstützung bezieht, erhält `offen` statt des feststehenden Ausschlusses. | `offen` erst nach den feststehenden Ausschlüssen. |
| 17 | 3 | `Kostentragung`, `haelftig` | Der Schlüssel `satz4-5` beansprucht auch Satz 5 (Verzugszinsen auf Vorschüsse und Verrechnung, § 40 Abs 10), der nirgends gerechnet ist; Sätze 2 und 3 haben weder Schlüssel noch Grund. | `satz4`; Sätze 2, 3, 5 zuordnen. |
| 18 | 4 | `Heim`, `## Geltungsbeginn` | „Vor dem 1. Jänner 2021 liefern die Funktionen none“ trifft nur auf `investitionsHoechstbetrag` (und `gleicheObergrenzen` vor 1. 11. 2022) zu. | Satz einschränken. |
| 19 | 4 | `Kostentragung`, `## Geltungsbeginn` | Die genannte Funktion `zinsen` heißt `verzugszinsenProzent`. | Name berichtigen. |
| 20 | 4 | `Richtsatz`, `## Befunde` (Aufrunden) | „käme ein höherer Satz heraus“ gilt nicht immer, nur ein Beispiel ist bewiesen. | „kann … herauskommen“. |

## Ohne Befund

* § 12 Abs 2: Lücke und Doppelung der geltenden Fassung bestehen so im Text; die alte Fassung galt bis 31. 5. 2011. Die Doppelung betrifft nur Ehegatten, die nicht selbst unterhaltsberechtigte Angehörige sind, was die getrennten Eingaben abbilden.
* § 6 Abs 3 Z 6 (nur soziale Dienste, rechtmäßiger Aufenthalt, Grundversorgung), Abs 4 Einleitung.
* § 17 Abs 8 Rundung in beiden Lesarten, Abs 4a 35 und 36 Nächte mit Gegenlesart, Abs 9, Schwellen 10 und 35 vH.
* § 40 Abs 4 Sätze ab 1995, Abs 8, Abs 10 (75 vH, dritter und vierter Werktag), § 41 Termine, Höhe, Verlangen und `haelftig`.
* § 49, § 50 Abs 1 bis 3, die Grenze 17./18. 7. 2020.
* Alle Antworten beginnen mit Ja, Nein oder Offen.

## Zum Prüfblatt

Stichprobe von als wirkungslos geführten Teilen: §§ 1 bis 4 (nicht durchwegs wirkungslos, siehe Fund 15), § 52 (Abgabenbefreiung, für die gerechneten Fragen ohne Wirkung), §§ 50a bis 50f (ohne Wirkung auf Beträge). Bei §§ 58 bis 61 fehlen § 58 Abs 6, § 61 Abs 18 und die Übergangsartikel zu LGBl. Nr. 28/1995 (Funde 7 bis 10).

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 | `Leistungsanspruch.andereHilfe`: tatsächlich geleistete (auch freiwillige) Hilfe schließt aus; Rechtsgrund nur für die bloß durchsetzbare Forderung; VwGH Ra 2017/10/0107 im Kopf. |
| 2 | `Richtsatz.kategorie` verlangt beim Lebensgefährten dessen Hilfebedürftigkeit; Spannung im Kopf von `SbgSHG/Richtsatz.lean`. |
| 3 | `Rueckerstattung.strafrahmen`: `none` vor 2002. |
| 4 | `abOktober2022` (§ 61 Abs 16); Schutzbedürftige im Oktober 2022 `offen`. |
| 5 | § 6 Abs 4 nicht für österreichische Staatsbürger; Z 2 aus Einreiseart und fehlender Gleichstellung. |
| 6 | Kopf von `SbgSHG/Heim.lean`: tatsächliche Unterbringung als nicht modelliert. |
| 7 | `Heim.investitionsHoechstbetrag` mit Eingabe `privatSeit2002` (`none`). |
| 8 | `Kostentragung.promilleTageszentren` (2023: 25 vH). |
| 9 | Beiträge vor 1995 `none`. |
| 10 | `Richtsatz.hoechstaufwand` mit Eingabe `altfall`. |
| 11 | `Richtsatz.sonderzahlung` mit Eingabe `monatlich`. |
| 12, 13 | Fragen berichtigt. |
| 14 | `Heim.gleicheObergrenzen`: `none` bis 10 vH. |
| 15 | § 2 Abs 1 Satz 3 und § 3 unter „Nicht modelliert“. |
| 16 | Art-50-`offen` erst nach den feststehenden Ausschlüssen. |
| 17 | Schlüssel nur für § 41 Satz 4; Sätze 2, 3, 5 als nicht modelliert. |
| 18–20 | Prosa berichtigt. |
