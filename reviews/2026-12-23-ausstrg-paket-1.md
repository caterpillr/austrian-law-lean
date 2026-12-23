# AußStrG, Paket 1: Allgemeine Bestimmungen, §§ 1 bis 35 (BGBl. I Nr. 111/2003)

Stand: 23. Dezember 2026, Zweig `ausstr-1`, geprüft und überarbeitet, siehe `2026-12-23-ausstrg-paket-1-review.md`. Keine Rechtsauskunft.

## Umfang

36 Dokumente (§§ 1 bis 35 und 10a) im Rechtsstand `stand/AussStrG-20003047.json`, dazu die Übergangsbestimmungen §§ 199, 202, 203, 207c, 207d, 207g, 207h, 207m, 207o, 207q. § 0 (NOR40214409) enthält nur Titel und Fundstellen und ist nicht erfasst. `tools/stellen.py --streng`: alle Absätze und Sätze zugeordnet.

| Modul (`AussStrG/`) | Bestimmungen |
| --- | --- |
| `Geltung` | §§ 199, 202, 203, 207c bis 207q: ein gemeinsames Zeitregime |
| `Parteien` | §§ 1 bis 3 |
| `Vertretung` | §§ 4 bis 7 |
| `Einleitung` | §§ 8 bis 12, 10a |
| `Verfahrensfuehrung` | §§ 13 bis 17 |
| `Verhandlung` | §§ 18 bis 20 |
| `Verfahrensbehelfe` | §§ 21, 22, 24 |
| `Fristen` | § 23 |
| `Stillstand` | §§ 25 bis 29 |
| `Vergleich` | § 30 |
| `Beweis` | §§ 31 bis 35 |

Neue Fragen: `Fragen/Ausserstreit` (Brauche ich einen Anwalt? Was, wenn ich auf die Aufforderung nicht antworte?). Eine vorhandene Frage zu diesen Punkten gab es nicht.

## Verweise auf die ZPO

| Stelle | verwiesen | ausgenommen / abweichend | verwendetes Modul |
| --- | --- | --- | --- |
| § 2 Abs 3 | Fähigkeit, selbst zu handeln, gesetzlicher Vertreter | — | `ZPO.Prozessfaehigkeit.prozessfaehig` |
| § 4 Abs 3 | § 73a ZPO (Gebärdensprache) | — | `ZPO.Gebaerdensprachdolmetscher` |
| § 6 Abs 4 | ZPO-Vertretungsregeln (ohne Nennung) | — | keines (nicht modelliert) |
| § 7 Abs 1 und 2 | Verfahrenshilfe, Prozessbegleitung | Zustellung und Rekurs nur Antragsteller und Revisor; Fristbeginn nach § 7 Abs 2 | `ZPO.VerfahrenshilfeFristlauf.Entscheidung`, eigene Regel |
| § 10 Abs 5 | Rechtzeitigkeit nach Verbesserung (wie § 85 ZPO) | Fristverlängerung der Notfrist ausgeschlossen | `ZPO.SchriftsatzVerbesserung` |
| § 10 Abs 6 | § 86a ZPO | — | `ZPO.SchriftsatzBeleidigung.zurueckweisungBeleidigend` |
| § 10a | Geheimhaltung der Wohnanschrift | nur Voraussetzung des Weglassens | `ZPO.SchriftsatzInhalt` (nur zitiert) |
| § 14 | Anleitungs- und Belehrungspflicht | zusätzlich besondere Belehrung für nicht anwaltlich/notariell Vertretene | — |
| § 19 Abs 5 | §§ 171 Abs 2, 3, 173, 174 Abs 2, 175 Abs 2 | § 174 Abs 1 (drei Vertrauenspersonen) nicht: eine | `ZPO.Verhandlungsoeffentlichkeit171` (nicht erneut gerechnet) |
| § 21 | Wiedereinsetzung | § 154 ausgenommen; nur wenn kein Rechtsmittel/neuer Antrag hilft | `ZPO.VersaeumungWiedereinsetzung` |
| § 22 | Protokolle, Akten, Sitzungspolizei, Beleidigungen, Strafen | — | reine Verweisung, nicht modelliert |
| § 23 Abs 1 | Fristenvorschriften | **§ 222 (Hemmung) ausgenommen** | `ZPO.Fristberechnung125`, `ZPO.Bevollmaechtigte34.tagesfristEnde` (`Regel.zpo126`) |
| § 23 Abs 2 | Notfrist, keine Verlängerung | Rechtsmittel, Beantwortung, Abänderungsantrag | `ZPO.FristenFestsetzung` |
| § 24 | Zustellvorschriften, ZustG, § 117 Abs 2 (Edikte) | — | `ZPO.ZustellungZivilprozess.zustellungAnNachRechtsprechung` |
| § 28 | Ruhen (ähnlich §§ 168 f) | Notfristen laufen weiter | `ZPO.RuhenVerfahren168` (Fristlauf, Mindestdauer) |
| § 26 Abs 3 | Neubeginn der Fristen | mit Zustellung des Fortsetzungsbeschlusses | `ZPO.UnterbrechungWirkung163.fristendeNachAufnahme` |
| § 18 Abs 2 | Voraussetzungen wie § 132a Abs 1 (Erläuterungen) | — | `ZPO.TagsatzungAnberaumung.videotagsatzungMoeglich` |
| § 30 Abs 2 | § 132a Abs 3, Ausfertigungen | — | `ZPO.TagsatzungAnberaumung.vergleichErfordernisse`, `ZPO.Vergleich204` |
| § 35 | Beweisvorschriften | Gemeinschaftlichkeit, Fortsetzung ohne ausstehende Beweise, eidliche Vernehmung ausgenommen | — |

Ohne Verweis wird die ZPO nicht angewendet; Ausnahme ist die Unterbrechung nach § 190 ZPO, die der OGH analog anwendet (RS0116275, im Kopf von `Stillstand` als nicht modelliert).

## Lesarten und Annahmen

* Ohne ‚nur‘ kein Umkehrschluss (`nichtGeregelt`); Wertungen als `Wertung`.
* § 3 Abs 1: mögliche einheitliche Streitpartei (RS0125593) ergibt `offen`.
* § 4 Abs 2: Dolmetscher bei fehlender Sprachkenntnis zuerst (RS0128808).
* § 5 Abs 4: Wird vor Rechtskraft zugestellt, ist der neue Fristbeginn `offen` zwischen beiden Tagen.
* § 6: Die Vertretungspflicht trifft nur den Revisionsrekurs; im Rekurs beschränkt § 6 nur, wer auftreten darf.
* § 9 Abs 3: ohne den Hinweis `offen`.
* § 17: nur Befugnis („kann“); die Äußerung zählt je Punkt (RS0114222); ohne Hinweis oder ohne Zustellung wie eine Klage `ausgeschlossen`.
* § 18 Abs 2: Tunlichkeit und Technik immer, die ausdrückliche Zustimmung ersetzt nur das Fehlen eines Widerspruchs (2093 BlgNR 27. GP).
* § 28 Abs 3: Fortsetzung bis zum rechnerischen Ende der drei Monate ausgeschlossen, nach dem verschobenen Ende zulässig, dazwischen `offen`.
* § 29 Abs 2: sechs Monate als Summe aller Anordnungen je Sache.

## Übergangsrecht

Eine Funktion entscheidet: `Geltung.stand` (Vergleich mit `Datum.lt`); ohne gelesene Fassung kein Ergebnis. Der Beginn steht **je Absatz** in `fassungAb` (§ 10a: `fassungAb10a`, § 35: `fassungAb35`); seit dem 1. Jänner 2005 wortgleiche Absätze rechnen ab 2005. Die Tabelle der geänderten Absätze mit den Fundstellen steht im Kopf von `Geltung`; die Vorfassungen sind über das RIS je Stichtag gelesen.

| Anknüpfungstag | Bestimmung |
| --- | --- |
| Datum der angefochtenen Entscheidung | § 6 (§ 203 Abs 1) |
| Datum der Entscheidung über den Antrag | § 7 (§ 203 Abs 2) |
| Einlangen des Antrags | § 11 (§ 203 Abs 3) |
| Datum der Entscheidung | § 24 Abs 3 (§ 203 Abs 4) |
| Eintritt des auslösenden Umstands | §§ 25 bis 28 (§ 203 Abs 5) |
| Einlangen des Schriftsatzes | § 10 Abs 6 (§ 207h) |
| Vorher im streitigen Verfahren anhängig | § 202 |
| Tag der Verfahrenshandlung | alle anderen |

Ohne Datumsgrenze (heutige Rechtslage) sind die im Kopf von `Geltung` genannten Funktionen.

## Schnittstellen für spätere Pakete

* `AussStrG.Fristen.tagesfrist23`, `wochenfrist23`, `monatsfrist23`, `frist23`, `notfrist23`, `verlaengerung23`: die einzigen Fristfunktionen.
* `AussStrG.Geltung.stand`, `nurGeltend`, `fassungAb` (Paket 8 erweitert).
* `AussStrG.Parteien.parteistellung`, `Vertretung.vertretungspflicht6`, `vertreterBefugt6`, `Verfahrensbehelfe.zustellungsempfaenger`, `Verfahrensbehelfe.wiedereinsetzung`.

## Geänderte veröffentlichte Ergebnisse

| Modul/Norm | vorher | nachher | Bestimmung |
| --- | --- | --- | --- |
| `UbG.Fristen.fristendeTage/Wochen/Monate`, `naechsterWerktag` (genutzt von `UbG.Kontrolle`, `UbG.Aufnahme`, `HeimAufG.Gericht`, `KartG.Pruefverfahren`, `UbG.Voraussetzungen`, `Faelle.Unterbringung`) | Feiertage und Karfreitag nur 2026 und 2027 | Feiertage jedes Jahres (ARG), Karfreitag jedes Jahr; für 2026 und 2027 gleiche Ergebnisse | § 23 Abs 1 AußStrG mit § 126 Abs 2 ZPO |
| `UbG.Fristen.kalenderFrist`, `kalenderWerktag` | öffentliche Definitionen | entfallen, `keinWerktag` neu | (Signatur) |
| `EO.Verfuegungsrekurs402.vertreterBefugt402` | Stellen des § 6 Abs 3 AußStrG nur als andere Vertreter (ausgeschlossen) | `stelleNachAbs3`: `nichtGeregelt` | § 402 Abs 3a EO, § 6 Abs 3 AußStrG |

Beide Zeilen stehen auch in `CORRECTIONS.md`. `MRG.Verfahren` erhält `rechtsmittelfrist_wie_ausstrg`.

## Rechtsprechung

Aus der Vorbereitung und zusätzlich abgefragt (je §: Justiz bis 50, VfGH bis 20 Treffer, §§ 1 bis 35, 10a, 199, 203). Wo mehr Treffer bestehen, sind nur die ersten 50 gelesen. Viele Treffer betreffen das AußStrG 1854 und wurden nicht übertragen (gekennzeichnet in den Modulköpfen, etwa RS0006941 zu § 185 Abs 3 aF, nach RS0120657 fortzuschreiben). VfGH: zu diesen Bestimmungen keine Aufhebung gefunden; G532/2023 (Zustimmungsfiktion) abgelehnt. Art 6 EMRK und mündliche Verhandlung: kein VfGH-Treffer zu §§ 18 bis 20.

## Nicht modelliert

Siehe Abschnitt „Nicht modelliert“ je Modul. Wesentlich: § 22 (reine Verweisung), § 6 Abs 4, § 7 Abs 1 Satz 1, § 13 Abs 1 und 2 (Programmsätze), § 14 Satz 1, § 1 Abs 1.

## Mutation

`tools/mutiere.py`, `-j 1`, die elf neuen Module und `UbG/Fristen`; nach der ersten Runde Grenzfall-Sätze ergänzt und die geänderten Module erneut mutiert. Überlebende, alle als gleichwertig eingeordnet:

* Vertauschte Argumente von `Wertung.und`, `Wertung.oder`, der Addition in `innehaltenAnfechtbar` und der beiden Eingaben von `ausfertigung` (symmetrisch).
* Vertauschte Paragrafennummer im Zeitregime, wo beide Paragrafen am selben Tag beginnen (19/20, 27/28/29, 11/12, 30/31).
* `Fristen.verschoben`: die Karfreitags-Wertung wirkt bei `Regel.zpo126` nicht.
* `Parteien.parteistellung`: nur vertauschte Argumente.

Definitionen ohne gültigen Mutanten sind konstante Ergebnisse (etwa `rechtsmittelGegenAufforderung`) und einfache Fallunterscheidungen, deren Fälle durch `decide`-Sätze belegt sind.

## Nicht geprüft

* Kein Gate, kein Vollbau, kein Link-Check der Website.
* EU-Recht; Gesetzesmaterialien außer 2093 BlgNR 27. GP.
* Die Rechtssätze sind nur im Wortlaut zitiert; gelesen sind 3 Ob 63/15h, 5 Ob 185/15i, 5 Ob 86/24v und 5 Ob 127/16m.
* Die Spalte „ausgenommen/abweichend“ beschreibt den Verweis; die verwiesenen ZPO-Vorschriften wurden nicht erneut geprüft.
