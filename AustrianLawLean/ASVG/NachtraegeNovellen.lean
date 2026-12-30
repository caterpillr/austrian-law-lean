import AustrianLawLean.ASVG.NachantraegeAltfaelle547
import AustrianLawLean.ASVG.Integritaetsabgeltung213a

/-!
# Anträge ohne Endfrist aus den Übergangsartikeln alter Novellen (1962 bis 1990)

Fassung: RIS, geltende Fassung vom 30. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`), Übergangsartikel:
Art. 4 (`NOR12161083`),
Art. 2 (`NOR12160999`),
Art. 2 (`NOR12161017`),
Art. 2 (`NOR40218613`),
Art. 6 (`NOR12160994`),
Art. 6 (`NOR12161035`),
Art. 6 (`NOR12161050`),
Art. 6 (`NOR12161059`),
Art. 6 (`NOR12161064`),
Art. 6 (`NOR12161072`),
Art. 6 (`NOR12161067`),
Art. 6 (`NOR12161092`),
Art. 6 (`NOR12161097`),
Art. 6 (`NOR12161104`),
Art. 6 (`NOR12161107`).

Viele Novellen haben neue Unfälle und Berufskrankheiten anerkannt oder § 502 erweitert und eine Antragsfrist gesetzt, nach deren Ablauf
der Anspruch nicht verfällt, sondern nur später beginnt. Für lebende Versicherte und Hinterbliebene kann das bis heute zählen.

Das ist keine vollständige Liste aller Antragsrechte ohne Endfrist. Gesucht wurde in den 116 Übergangs- und Anlagendokumenten dieses
Pakets nach den Formeln ‚sonst ab‘, ‚in allen anderen Fällen‘, ‚Antrag später‘ und ‚nach dem … gestellt‘; nicht gerechnete Treffer stehen
mit Grund unter ‚Nicht modelliert‘ (auch in den Modulen `RueckerwerbErstattung17` und `GeringfuegigFortbestand704`).

Zitate:
* **Art. VI Abs 27 (BGBl. Nr. 13/1962):** „Wird der Antrag nach dem 31. Dezember 1962 gestellt, gebührt die Leistung ab dem der Antragstellung folgenden Monatsersten.“
* **Art. VI Abs 10 (BGBl. Nr. 588/1981):** „Wird der Antrag später gestellt, gebühren die Leistungen ab dem Tag der Antragstellung.“
* **Art. VI Abs 10 (BGBl. Nr. 642/1989):** „auf Antrag auch auf Versicherungsfälle anzuwenden, die vor dem 1. Jänner 1990 eingetreten sind, wenn seit dem Versicherungsfall keine wesentliche Besserung des körperlichen oder geistigen Zustandes des Versicherten erfolgt ist.“
* **Art. II Abs 10 (BGBl. Nr. 67/1967):** „gebührt diese Leistung ab 1. Jänner 1967, wenn der Antrag bis zum 31. Dezember 1967 gestellt wird, sonst ab dem auf die Antragstellung folgenden Tag.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH, gelesen die Entscheidungsgründe zu Art. VI Abs 10 BGBl. Nr. 642/1989: 10ObS97/92 (`ECLI:AT:OGH0002:1992:010OBS00097.92.0526.000`) und
10ObS2343/96y (`ECLI:AT:OGH0002:1996:010OBS02343.96Y.0917.000`). Beide gehen davon aus, dass ein lange vor 1990 eingetretener Unfall
kein Hindernis ist; in beiden Fällen scheiterte der Anspruch aus anderen Gründen (keine grobe Fahrlässigkeit bzw. Integritätsschaden
unter der Schwelle der Richtlinien). Suchen (Justiz): ‚642/1989 UND Integritätsabgeltung UND 1990‘ 1 Treffer (2Ob222/97d, nicht gelesen),
‚Art VI Abs 10 Integritätsabgeltung vor dem 1. Jänner 1990‘ 2 Treffer (die genannten). Zu den Anerkennungsregeln und zu § 502 nicht abgefragt; VwGH und VfGH nicht abgefragt.

## Befunde

* **Eine alte, erst später anerkannte Berufskrankheit kann noch heute geltend gemacht werden (`asvg_nachtrag_bk_heute`):** Nach Ablauf
  der Frist verfällt nichts; die Leistung beginnt mit dem folgenden Monatsersten oder mit dem Antragstag.

## Annahmen

(1) Die Voraussetzungen der jeweiligen Absätze (Krankheit oder völlige Erwerbsunfähigkeit am Tag des Inkrafttretens, Tod durch Unfall
oder Krankheit, Personenkreis, Anerkennung erst durch die Novelle) sind eine Wertung. (2) ‚frühestens ab‘ nennt nur die untere Grenze.
(3) Fällt das Ende einer Antragsfrist auf ein Wochenende, ist offen, ob ein Antrag am folgenden Werktag rechtzeitig war.
(4) Ob die Leistung im Einzelfall noch zusteht (etwa Höhe, Wiederaufnahme, Verjährung nach allgemeinen Regeln), ist nicht geprüft.

## Nicht modelliert

* @nicht-modelliert 10008147/art2@NOR12160999/abs1-3: Auf Antrag anwendbare Änderungen 1963 (Angehörige über 24 Jahre nach Art I Z 4, frühere Versicherungsfälle nach Z 7 und 8). Ein Antrag ist nach dem Wortlaut noch möglich (Beginn mit dem folgenden Monatsersten), aber welche Leistung die Ziffern ändern, steht im Dokument nicht; Anspruch und Höhe sind daher nicht bestimmbar.
* @nicht-modelliert 10008147/art2@NOR12160999/abs4: Beginn zu den Abs 2 und 3 (bis Ende 1963 ab August 1963, sonst Monatserster nach dem Antrag); Inhalt nicht bestimmbar, siehe Grund oben.
* @nicht-modelliert 10008147/art2@NOR12160999/abs5: Beitragssatz der Versicherungsanstalt der Eisenbahnen ab August 1963, seither ersetzt.
* @nicht-modelliert 10008147/art2@NOR12160999/abs6: Nachzahlung von Alters- und Todesleistungen, deren Geltendmachung 1938 bis 1945 aus Gründen des § 500 verhindert war, bis 9. Mai 1945: betrifft nur Zeiten vor 1945; ein Berechtigter wäre heute weit über 100.
* @nicht-modelliert 10008147/art2@NOR12161017/abs1: Anwendung auf am 31. Dezember 1966 noch nicht erschöpfte Krankenbehandlung: Leistungsfälle beendet.
* @nicht-modelliert 10008147/art2@NOR12161017/abs2-5: Auf Antrag anwendbare Änderungen 1967 (Angehörige über 26 Jahre nach Art I Z 12, frühere Versicherungsfälle nach Z 20 und 26). Ein Antrag ist nach dem Wortlaut noch möglich (Beginn mit dem folgenden Monatsersten), aber welche Leistung die Ziffern ändern, steht im Dokument nicht.
* @nicht-modelliert 10008147/art2@NOR12161017/abs6-9: Neuberechnung besonderer Steigerungsbeträge zum 1. Jänner 1967 samt Besitzstand und Nachentrichtung: einmalig abgewickelt.
* @nicht-modelliert 10008147/art2@NOR12161017/abs12: Zeiten nach § 502 Abs 4 alt gelten als Beitragszeiten bei Stichtag nach 1966: Zuordnung im Versicherungsverlauf, die längst festgestellt ist.
* @nicht-modelliert 10008147/art2@NOR40218613/abs1: Erstmeldungen 1969 (Frist abgelaufen).
* @nicht-modelliert 10008147/art2@NOR40218613/abs2-4: Kündigung privater Krankenversicherungen 1969 und steuerliche Rücklagen der Versicherer.
* @nicht-modelliert 10008147/art2@NOR40218613/abs5-8: Fristen zur Weiter- und Selbstversicherung 1969 (Februar 1969) und Herabsetzung der Beitragsgrundlage: abgelaufen.
* @nicht-modelliert 10008147/art2@NOR40218613/abs9: Art I Z 14 gilt auch für ältere Unfälle und Stichtage. Ein Antrag ist nach dem Wortlaut noch möglich (Beginn mit dem folgenden Monatsersten), aber was Z 14 ändert, steht im Dokument nicht.
* @nicht-modelliert 10008147/art2@NOR40218613/abs10-12: Anwendung neuer Bestimmungen auf frühere Versicherungsfälle mit Antragsfrist Juni 1969 für den früheren Beginn: die Lagen sind abgewickelt.
* @nicht-modelliert 10008147/art2@NOR40218613/abs13-14: Neubemessung von Unfallrenten auf Satzungs-Durchschnittssätze 1969: einmalig abgewickelt.
* @nicht-modelliert 10008147/art2@NOR40218613/abs17-19: Ergänzung einer früheren Übergangsregel (im Modul bei Art VI Abs 27 der 9. Novelle gerechnet), Beitrag des Bundes 1969 und Erhöhung der Beitragsgrundlage Weiterversicherter mit Antrag bis Ende 1969.
* @nicht-modelliert 10008147/art6@NOR12160994/abs1: Erstmeldungen 1962.
* @nicht-modelliert 10008147/art6@NOR12160994/abs2-4: Bestandsschutz der am 31. Dezember 1961 Pflichtversicherten (Antrag bis Juni 1962), Kündigung privater Versicherungen.
* @nicht-modelliert 10008147/art6@NOR12160994/abs5-8: Fristen zur freiwilligen Versicherung 1962, anhängige Verfahren und Beitragsgrundlage: abgelaufen.
* @nicht-modelliert 10008147/art6@NOR12160994/abs9-15: Anwendung der 9. Novelle auf frühere Versicherungsfälle und auf laufendes Krankengeld, Kinderbetreuungs- und Rentenfälle 1961/1962: befristete Vorgänge dieser Jahre.
* @nicht-modelliert 10008147/art6@NOR12160994/abs16: Auf Antrag anwendbare Änderungen der 9. Novelle (Art IV und V, nach Ziffern bezeichnet) auf ältere Fälle. Ein Antrag ist nach dem Wortlaut noch möglich (Beginn mit dem folgenden Monatsersten), aber was die Ziffern ändern, steht im Dokument nicht.
* @nicht-modelliert 10008147/art6@NOR12160994/abs17-21: Anwendung der 9. Novelle im laufenden Leistungsfall und auf Fälle 1961/1962.
* @nicht-modelliert 10008147/art6@NOR12160994/abs22-24: Verfahrensfristen 1961/1962 und Zusammensetzung der Hauptversammlung bis Ende 1963.
* @nicht-modelliert 10008147/art6@NOR12160994/abs26: Leistungsansprüche aus § 522 in der Fassung 1962 (Rentenfälle vor 1956). Ein Antrag ist nach dem Wortlaut noch möglich (Beginn mit dem folgenden Monatsersten); nicht gerechnet, weil die Ansprüche selbst aus § 522 folgen und dieser für diese Fassung nicht im Modell ist.
* @nicht-modelliert 10008147/art6@NOR12161035/abs1-2: Kündigung privater Krankenversicherungen 1973.
* @nicht-modelliert 10008147/art6@NOR12161035/abs3-12: Bestandsschutz am 31. Dezember 1972, Erstmeldungen, Dentistenkammer, freiwillige Versicherung bis März 1973, Verzugszinsen und Rückforderungen, Bundesbeitrag und Einbehalte 1973 bis 1975: abgelaufen oder verbraucht.
* @nicht-modelliert 10008147/art6@NOR12161035/abs13-16: Weiterversicherung am 31. Dezember 1972 (Aufwertung der Beitragsgrundlage) und Erhöhung für 1969 bis 1972: ausgeführt.
* @nicht-modelliert 10008147/art6@NOR12161035/abs17-28: Anwendung der 29. Novelle auf frühere Versicherungsfälle bzw. nur ab Stichtag 1973: erledigt.
* @nicht-modelliert 10008147/art6@NOR12161035/abs29-32: Besitzstand Ausgleichszulage aus 1972 (weiter zu gewähren, solange höher): betrifft Pensionen mit Bezug seit 1972, deren Empfänger weit über 100 wären.
* @nicht-modelliert 10008147/art6@NOR12161035/abs26a: Anwendung der §§ 253b Abs 3 und 276b Abs 3 (vorzeitige Alterspension bei langer Versicherungsdauer) auf frühere Stichtage samt Wiederaufleben einer weggefallenen Pension ab 1973: die Pensionsart ist abgeschafft, die Betroffenen sind weit über 100 oder die Frage ist längst erledigt.
* @nicht-modelliert 10008147/art6@NOR12161035/abs33-42: Anwendung auf Fälle ab 1971/1972, Überweisungsbeträge und Erstattungen mit nachgeholten Anträgen bis 1973, Zuständigkeitsfragen: Verfahren abgewickelt.
* @nicht-modelliert 10008147/art6@NOR12161050/abs1-2: Kündigung privater Versicherungen 1977 und steuerliche Rücklagen.
* @nicht-modelliert 10008147/art6@NOR12161050/abs5-7: Erstmaliger Versicherungsschutz und Meldungen 1977.
* @nicht-modelliert 10008147/art6@NOR12161050/abs8: Weiter- oder Selbstversicherte 1976 gelten als Selbstversicherte nach § 16 ohne § 124 Abs 1: eine Zuordnung, die längst vollzogen ist.
* @nicht-modelliert 10008147/art6@NOR12161050/abs9-10: Rücklagen und Kinderangehörige 1977.
* @nicht-modelliert 10008147/art6@NOR12161050/abs13: Frühere Versicherungsfälle seit 1977 (Übergangsgeld frühestens ab 1977): Leistungsfälle erledigt.
* @nicht-modelliert 10008147/art6@NOR12161050/abs14: § 251a in der Fassung der 32. Novelle gilt nur bei Stichtag nach 1978.
* @nicht-modelliert 10008147/art6@NOR12161050/abs15: Neubemessung nach § 251a Abs 7 auf Antrag für Stichtage von Juli 1958 bis 1978, wenn Zeiten nach GSPVG oder B-PVG fehlen. Ein Antrag ist nach dem Wortlaut noch möglich (Beginn mit dem folgenden Monatsersten), der Betrag sinkt dabei nicht; die Neubemessung selbst ist nicht gerechnet.
* @nicht-modelliert 10008147/art6@NOR12161050/abs16-17: Ergänzende Regeln zur Zusammenrechnung nach § 251a alter Fassung.
* @nicht-modelliert 10008147/art6@NOR12161050/abs18-20: Besitzstand Ausgleichszulage aus 1976 und 1977: Empfänger weit über 90, der Betrag mindert sich mit jeder Änderung.
* @nicht-modelliert 10008147/art6@NOR12161050/abs21-22: Rehabilitationsausschüsse, Amtsdauer bis 1978.
* @nicht-modelliert 10008147/art6@NOR12161050/abs28-32: Beiträge 1976, Arbeitslosenzeiten 1976, Neubemessung fester Unfallrentenbeträge ab 1977, Knappschaftspension mit Antrag bis Ende 1977, Ausgleichszulage: ausgeführt.
* @nicht-modelliert 10008147/art6@NOR12161059/abs1: Erstmeldungen 1979.
* @nicht-modelliert 10008147/art6@NOR12161059/abs2: Antragstellung zur Selbstversicherung bei am 1. Jänner 1979 offener Frist: abgelaufen.
* @nicht-modelliert 10008147/art6@NOR12161059/abs3: Weitergewährung freiwilliger sozialer Zuwendungen an Bedienstete 1979: Verwaltung.
* @nicht-modelliert 10008147/art6@NOR12161059/abs6: Geltung neuer Versicherungszeiten nur bei Stichtag ab 1979.
* @nicht-modelliert 10008147/art6@NOR12161059/abs8: § 258 Abs 2 gilt nicht bei Ehen aus 1978 bis 1981 nach Scheidung gemäß § 55 EheG mit höchstens 25 Jahren Altersunterschied: die Befristung der Hinterbliebenenpension des § 258 Abs 2 trifft solche Ehen nach mehr als 40 Jahren Dauer ohnehin nicht mehr.
* @nicht-modelliert 10008147/art6@NOR12161059/abs12: Übergangsregel zu den Richtlinien für die besondere Schutzbedürftigkeit bis zu deren Wirksamwerden: erledigt.
* @nicht-modelliert 10008147/art6@NOR12161064/abs1: Ende der früheren Höherversicherung mit Ende 1979, zuerkannte Leistungen bleiben gewahrt.
* @nicht-modelliert 10008147/art6@NOR12161064/abs2-3: Vergütung alter Beiträge und Geltung nur bei Versicherungsfall nach 1979.
* @nicht-modelliert 10008147/art6@NOR12161064/abs6-7: Zusatzversicherung nach § 22a: Neufeststellung bei Antrag innerhalb eines Jahres nach deren Beginn, danach ab Monatserstem; hängt an einer Verordnung je Körperschaft, die nicht gelesen ist.
* @nicht-modelliert 10008147/art6@NOR12161064/abs8-10: Stichtagsgrenze 1979 für Ersatzzeiten und Mustersatzung: Verwaltung bzw. erledigt.
* @nicht-modelliert 10008147/art6@NOR12161067/abs1-4: Pflichtversicherung der Amtsträger der Evangelischen Kirche H.B. ab 1981 (Ausnahme ab 65, Einkauf durch Pauschalbetrag, Verzeichnis, Erstmeldungen): Personengruppe klein und Vorgänge abgeschlossen.
* @nicht-modelliert 10008147/art6@NOR12161067/abs5: Lohnstufenschema für die Richtzahl 1982.
* @nicht-modelliert 10008147/art6@NOR12161067/abs6: Verzugszinsen bis zur Verordnung und Beitragszeiträume vor 1981.
* @nicht-modelliert 10008147/art6@NOR12161067/abs7: Mahnverfahren bis Ende 1980.
* @nicht-modelliert 10008147/art6@NOR12161067/abs8-10: Geltung nur bei Stichtag nach 1980 und Bedachtnahme auf Bescheide bis 1938.
* @nicht-modelliert 10008147/art6@NOR12161067/abs11: § 251a alt für Stichtage 1979 auf Antrag bis Ende 1981: Frist abgelaufen.
* @nicht-modelliert 10008147/art6@NOR12161072/abs1-2: Vorstandsmitglieder nach § 4 Abs 3 Z 10 und Befreiungsantrag binnen eines Jahres: 1981/1982 abgewickelt.
* @nicht-modelliert 10008147/art6@NOR12161072/abs3-7: Erstmeldungen 1982, rückwirkende Befreiung von der Vollversicherung, Kündigung privater Versicherungen, Kostenersätze bis zur Satzung.
* @nicht-modelliert 10008147/art6@NOR12161072/abs8-9: Alte Entbindungs- und Versicherungsfälle bis 1981.
* @nicht-modelliert 10008147/art6@NOR12161092/abs1: Erstmeldungen 1986.
* @nicht-modelliert 10008147/art6@NOR12161092/abs2-3: Kündigung privater Versicherungen 1986.
* @nicht-modelliert 10008147/art6@NOR12161092/abs4-5: Rückforderungen und Unterstützungsfonds der Pensionsträger.
* @nicht-modelliert 10008147/art6@NOR12161092/abs6: Geltung nur bei Stichtag nach 1985.
* @nicht-modelliert 10008147/art6@NOR12161092/abs7: Fortdauer von Angehörigenansprüchen am 31. Dezember 1985, solange der damalige Anspruch besteht: Altfälle von 1985.
* @nicht-modelliert 10008147/art6@NOR12161092/abs10-13: Pensionsregeln nur bei Stichtag nach 1984/1985 und Ausgleichszulage 1986: erledigt.
* @nicht-modelliert 10008147/art6@NOR12161092/abs16: Weitergeltung alter Regeln bis zu den neuen Richtlinien und dem Heilmittelverzeichnis: erledigt.
* @nicht-modelliert 10008147/art6@NOR12161097/abs1: Erstmeldungen 1988.
* @nicht-modelliert 10008147/art6@NOR12161097/abs2: Übergang für Studienberechtigungsversicherte bis September 1988.
* @nicht-modelliert 10008147/art6@NOR12161097/abs3: Fortdauer von Angehörigenansprüchen am 31. Dezember 1987: Altfälle.
* @nicht-modelliert 10008147/art6@NOR12161097/abs6: Geltung nur bei Stichtag nach 1986.
* @nicht-modelliert 10008147/art6@NOR12161097/abs7-9: Ersatzzeiten der Jahrgänge bis 1937 und Regeln nur für Stichtage ab 1988: wirkt nur in Bemessungen mit Stichtag 1988 bis 1992, kein Antragsrecht.
* @nicht-modelliert 10008147/art6@NOR12161097/abs11-13: Bemessungszeit nach Stichtagen 1988 bis 1991, Sonderunterstützung mit Antrag vor 1988 und § 252 Abs 2 Z 1 für Kinder, die nach 1987 das 18. Lebensjahr vollenden (Teil der geltenden Fassung): kein eigenes Antragsrecht.
* @nicht-modelliert 10008147/art6@NOR12161097/abs14: Frist des § 506b Abs 7 ab Inkrafttreten: abgelaufen.
* @nicht-modelliert 10008147/art6@NOR12161097/abs19: Nachentrichtung von Beiträgen für Stichtage vor 1989 bis Ende 1988: abgelaufen.
* @nicht-modelliert 10008147/art6@NOR12161097/abs20: Versicherungswert bei am 31. Dezember 1987 festgestellten Ausgleichszulagen: Altfälle von 1987.
* @nicht-modelliert 10008147/art6@NOR12161104/abs1: Freiwillige soziale Zuwendungen an Bedienstete: Verwaltung.
* @nicht-modelliert 10008147/art6@NOR12161104/abs2: Ruhen der Witwenpensionen mit Anfall bis Ende 1989 nur über 7 233 S Erwerbseinkommen: das Ruhen nach § 94 ist seither aufgehoben.
* @nicht-modelliert 10008147/art6@NOR12161104/abs4: Geltung nur bei Stichtag nach 1989.
* @nicht-modelliert 10008147/art6@NOR12161104/abs5: § 292 Abs 4, 8 und 10 bis 13 gilt auch für ältere Stichtage, ohne Antrag: in der laufenden Ausgleichszulage wirksam.
* @nicht-modelliert 10008147/art6@NOR12161104/abs8-9: Überweisungsbeträge nach § 314 und neues Feststellungsverfahren für vor 1990 erledigte Anträge (Antrag bis Juni 1991 für den früheren Beginn): abgewickelt.
* @nicht-modelliert 10008147/art6@NOR12161107/abs1: Fortdauer von Angehörigenansprüchen am 30. Juni 1990: Altfälle.
* @nicht-modelliert 10008147/art6@NOR12161107/abs2: § 18a auch bei bereits beendeter Selbstversicherung wegen Vollendung des 27. Lebensjahres des Kindes: die geltende Fassung des § 18a reicht bis zum 40. Lebensjahr.
* @nicht-modelliert 10008147/art6@NOR12161107/abs3-4: Amtswegige Anwendung des § 86 und Anpassungsfaktor 1991: erledigt.
* @nicht-modelliert 10008147/art6@NOR12161107/abs5: Unwirksame Weiterversicherungsbeiträge und Rückforderung binnen fünf Jahren: verjährt.
* @nicht-modelliert 10008147/art6@NOR12161107/abs6: § 238a nur bei Stichtag nach Juni 1990.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Übergangsartikel 1962 bis 1990 des ASVG (spät anerkannte Unfälle und Berufskrankheiten, begünstigte Personen, § 213a vor 1990), OGH 10ObS97/92, 10ObS2343/96y | `asvg_nachtrag_bk_heute`, `asvg_nachtrag_fristen`, `asvg_213a_altfall_beispiele`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.NachtraegeNovellen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG.NachantraegeAltfaelle547 (Beginn folgenderMonatserster)

/-! ## Spät anerkannte Unfälle und Berufskrankheiten (Novellen 1962 bis 1990) -/

/-- Die Novelle, die die Anerkennung gebracht hat (nach dem Tag des Inkrafttretens). -/
inductive Novelle where
  /-- 9. Novelle, BGBl. Nr. 13/1962 (1. 1. 1962). -/
  | n1962
  /-- BGBl. Nr. 17/1969 (1. 1. 1969). -/
  | n1969
  /-- BGBl. Nr. 31/1973 (1. 1. 1973). -/
  | n1973
  /-- 32. Novelle, BGBl. Nr. 704/1976 (1. 1. 1977). -/
  | n1977
  /-- BGBl. Nr. 684/1978 (1. 1. 1979). -/
  | n1979
  /-- BGBl. Nr. 530/1979 (1. 1. 1980). -/
  | n1980
  /-- BGBl. Nr. 585/1980 (1. 1. 1981). -/
  | n1981
  /-- BGBl. Nr. 588/1981 (1. 1. 1982). -/
  | n1982
  /-- BGBl. Nr. 111/1986 (1. 1. 1986). -/
  | n1986
  /-- BGBl. Nr. 609/1987 (1. 1. 1988). -/
  | n1988
  /-- BGBl. Nr. 642/1989 (1. 1. 1990). -/
  | n1990
  /-- BGBl. Nr. 294/1990 (1. 7. 1990). -/
  | n1990Juli
  deriving DecidableEq, Repr

/-- Was erst durch die Novelle anerkannt wird. -/
inductive Art where
  /-- Arbeitsunfall (auch gleichgestellt). -/
  | arbeitsunfall
  /-- Berufskrankheit nach der Anlage 1. -/
  | berufskrankheit
  /-- Krankheit, die nach § 177 Abs 2 im Einzelfall wie eine Berufskrankheit entschädigt werden könnte (32. Novelle). -/
  | einzelfall
  deriving DecidableEq, Repr

/-- Welche Kombinationen die Novelle regelt. `todesfall`: es geht um Leistungen an Hinterbliebene. -/
def regelt : Novelle → Art → Bool → Bool
  | .n1962, .berufskrankheit, false => true
  | .n1969, .berufskrankheit, false => true
  | .n1973, .berufskrankheit, _ => true
  | .n1977, .berufskrankheit, _ => true
  | .n1977, .einzelfall, _ => true
  | .n1977, .arbeitsunfall, false => true
  | .n1979, .arbeitsunfall, _ => true
  | .n1979, .berufskrankheit, _ => true
  | .n1980, .arbeitsunfall, _ => true
  | .n1981, .berufskrankheit, _ => true
  | .n1982, .berufskrankheit, _ => true
  | .n1986, .berufskrankheit, _ => true
  | .n1988, .arbeitsunfall, _ => true
  | .n1988, .berufskrankheit, _ => true
  | .n1990, .arbeitsunfall, false => true
  | .n1990Juli, .berufskrankheit, _ => true
  | _, _, _ => false

/-- Tag, ab dem die Leistung frühestens gebührt. -/
def inkraft : Novelle → Datum
  | .n1962 => ⟨1962, 1, 1⟩
  | .n1969 => ⟨1969, 1, 1⟩
  | .n1973 => ⟨1973, 1, 1⟩
  | .n1977 => ⟨1977, 1, 1⟩
  | .n1979 => ⟨1979, 1, 1⟩
  | .n1980 => ⟨1980, 1, 1⟩
  | .n1981 => ⟨1981, 1, 1⟩
  | .n1982 => ⟨1982, 1, 1⟩
  | .n1986 => ⟨1986, 1, 1⟩
  | .n1988 => ⟨1988, 1, 1⟩
  | .n1990 => ⟨1990, 1, 1⟩
  | .n1990Juli => ⟨1990, 7, 1⟩

/-- Letzter Tag der Antragsfrist. -/
def fristEnde : Novelle → Datum
  | .n1962 => ⟨1962, 12, 31⟩
  | .n1969 => ⟨1969, 12, 31⟩
  | .n1973 => ⟨1973, 12, 31⟩
  | .n1977 => ⟨1977, 12, 31⟩
  | .n1979 => ⟨1979, 12, 31⟩
  | .n1980 => ⟨1980, 12, 31⟩
  | .n1981 => ⟨1981, 12, 31⟩
  | .n1982 => ⟨1982, 12, 31⟩
  | .n1986 => ⟨1986, 12, 31⟩
  | .n1988 => ⟨1988, 12, 31⟩
  | .n1990 => ⟨1990, 12, 31⟩
  | .n1990Juli => ⟨1991, 6, 30⟩

/-- Fällt das Fristende auf ein Wochenende (31. 12. 1977 und 1988 Samstag, 30. 6. 1991 Sonntag), der nächste Werktag. -/
def fristOffenBis : Novelle → Datum
  | .n1977 => ⟨1978, 1, 2⟩
  | .n1988 => ⟨1989, 1, 2⟩
  | .n1990Juli => ⟨1991, 7, 1⟩
  | n => fristEnde n

/-- Bei verspätetem Antrag gebührt die Leistung ab dem Antragstag statt ab dem folgenden Monatsersten (Berufskrankheiten seit 1982). -/
def abAntragstag : Novelle → Art → Bool
  | .n1982, .berufskrankheit => true
  | .n1986, .berufskrankheit => true
  | .n1988, .berufskrankheit => true
  | .n1990Juli, .berufskrankheit => true
  | _, _ => false

/-- Der Versicherungsfall muss nach diesem Tag eingetreten sein. -/
def versicherungsfallNach : Novelle → Datum
  | .n1990 => ⟨1976, 12, 31⟩
  | _ => ⟨1955, 12, 31⟩

/-- Gemeinsamer Baustein der Übergangsregeln: bei Antrag bis `ende` gilt `rechtzeitig`, am nachgeholten Werktag nach einem Wochenende (bis
    `offenBis`) ist es offen, danach gebührt die Leistung ab `spaet`. -/
def fristBeginn (rechtzeitig : Beginn) (ende offenBis spaet antrag : Datum) : Beginn :=
  if Datum.le antrag ende then rechtzeitig
  else if Datum.le antrag offenBis then .offen
  else .ab spaet

/-- Beginn der Leistung, wenn erst die Novelle den Unfall oder die Krankheit anerkannt hat. `voraussetzung` fasst zusammen, was der
    jeweilige Absatz verlangt: die Anerkennung beruht erst auf der Novelle; bei lebenden Versicherten die Lage am Tag ihres Inkrafttretens
    (Krankheit, bzw. völlige Erwerbsunfähigkeit), bei Hinterbliebenen der Tod durch Unfall oder Krankheit; bei § 177 Abs 2 dessen
    Voraussetzungen; beim Arbeitsunfall 1977 und 1990 zusätzlich der Personenkreis (§ 8 Abs 1 Z 3 lit h und i, 1977 auch, wer bei
    früherem Wirksamkeitsbeginn versichert gewesen wäre). Was die Norm nicht erfasst, ergibt `nichtErfasst`.
    @key 10008147/art6@NOR12160994/abs27
    @key 10008147/art2@NOR40218613/abs16
    @key 10008147/art6@NOR12161035/abs43
    @key 10008147/art6@NOR12161035/abs44
    @key 10008147/art6@NOR12161050/abs11
    @key 10008147/art6@NOR12161050/abs12
    @key 10008147/art6@NOR12161050/abs25
    @key 10008147/art6@NOR12161050/abs26
    @key 10008147/art6@NOR12161050/abs27
    @key 10008147/art6@NOR12161059/abs4
    @key 10008147/art6@NOR12161059/abs5
    @key 10008147/art6@NOR12161059/abs10
    @key 10008147/art6@NOR12161059/abs11
    @key 10008147/art6@NOR12161064/abs4
    @key 10008147/art6@NOR12161064/abs5
    @key 10008147/art6@NOR12161067/abs12
    @key 10008147/art6@NOR12161067/abs13
    @key 10008147/art6@NOR12161072/abs10
    @key 10008147/art6@NOR12161072/abs11
    @key 10008147/art6@NOR12161092/abs8
    @key 10008147/art6@NOR12161092/abs9
    @key 10008147/art6@NOR12161097/abs4
    @key 10008147/art6@NOR12161097/abs5
    @key 10008147/art6@NOR12161097/abs17
    @key 10008147/art6@NOR12161097/abs18
    @key 10008147/art6@NOR12161104/abs3
    @key 10008147/art6@NOR12161107/abs7
    @key 10008147/art6@NOR12161107/abs8 -/
def beginn (n : Novelle) (a : Art) (todesfall : Bool) (voraussetzung : Wertung) (versicherungsfall antrag : Datum) : Beginn :=
  if !regelt n a todesfall then .nichtErfasst
  else if Datum.le versicherungsfall (versicherungsfallNach n) then .nichtErfasst
  else match voraussetzung with
    | .nein => .nichtErfasst
    | .offen => .offen
    | .ja => fristBeginn (.fruehestens (inkraft n)) (fristEnde n) (fristOffenBis n)
        (if abAntragstag n a then antrag else folgenderMonatserster antrag) antrag

/-- Wer eine 1976 anerkannte Berufskrankheit nie geltend gemacht hat, kann das heute noch: Die Leistung beginnt mit dem folgenden
    Monatsersten, bei einer 1986 anerkannten schon mit dem Antragstag. -/
theorem asvg_nachtrag_bk_heute :
    beginn .n1977 .berufskrankheit false .ja ⟨1975, 3, 1⟩ ⟨2026, 12, 30⟩ = .ab ⟨2027, 1, 1⟩ ∧
    beginn .n1986 .berufskrankheit false .ja ⟨1980, 3, 1⟩ ⟨2026, 12, 30⟩ = .ab ⟨2026, 12, 30⟩ := by decide +kernel

/-- Fristgrenzen jeder Novelle mit ihren Nachbartagen und die Versicherungsfallgrenzen 1955/1956 und 1976/1977. -/
theorem asvg_nachtrag_fristen :
    beginn .n1962 .berufskrankheit false .ja ⟨1960, 1, 1⟩ ⟨1962, 12, 31⟩ = .fruehestens ⟨1962, 1, 1⟩ ∧
    beginn .n1962 .berufskrankheit false .ja ⟨1960, 1, 1⟩ ⟨1963, 1, 1⟩ = .ab ⟨1963, 2, 1⟩ ∧
    beginn .n1969 .berufskrankheit false .ja ⟨1960, 1, 1⟩ ⟨1969, 12, 31⟩ = .fruehestens ⟨1969, 1, 1⟩ ∧
    beginn .n1969 .berufskrankheit false .ja ⟨1960, 1, 1⟩ ⟨1970, 1, 1⟩ = .ab ⟨1970, 2, 1⟩ ∧
    beginn .n1973 .berufskrankheit true .ja ⟨1960, 1, 1⟩ ⟨1973, 12, 31⟩ = .fruehestens ⟨1973, 1, 1⟩ ∧
    beginn .n1973 .berufskrankheit false .ja ⟨1960, 1, 1⟩ ⟨1974, 1, 1⟩ = .ab ⟨1974, 2, 1⟩ ∧
    beginn .n1977 .einzelfall true .ja ⟨1960, 1, 1⟩ ⟨1977, 12, 31⟩ = .fruehestens ⟨1977, 1, 1⟩ ∧
    beginn .n1977 .einzelfall false .ja ⟨1960, 1, 1⟩ ⟨1978, 1, 1⟩ = .offen ∧
    beginn .n1977 .berufskrankheit true .ja ⟨1960, 1, 1⟩ ⟨1978, 1, 2⟩ = .offen ∧
    beginn .n1977 .arbeitsunfall false .ja ⟨1960, 1, 1⟩ ⟨1978, 1, 3⟩ = .ab ⟨1978, 2, 1⟩ ∧
    beginn .n1979 .arbeitsunfall true .ja ⟨1960, 1, 1⟩ ⟨1979, 12, 31⟩ = .fruehestens ⟨1979, 1, 1⟩ ∧
    beginn .n1979 .berufskrankheit false .ja ⟨1960, 1, 1⟩ ⟨1980, 1, 1⟩ = .ab ⟨1980, 2, 1⟩ ∧
    beginn .n1980 .arbeitsunfall false .ja ⟨1960, 1, 1⟩ ⟨1980, 12, 31⟩ = .fruehestens ⟨1980, 1, 1⟩ ∧
    beginn .n1980 .arbeitsunfall true .ja ⟨1960, 1, 1⟩ ⟨1981, 1, 1⟩ = .ab ⟨1981, 2, 1⟩ ∧
    beginn .n1981 .berufskrankheit true .ja ⟨1960, 1, 1⟩ ⟨1981, 12, 31⟩ = .fruehestens ⟨1981, 1, 1⟩ ∧
    beginn .n1981 .berufskrankheit false .ja ⟨1960, 1, 1⟩ ⟨1982, 1, 1⟩ = .ab ⟨1982, 2, 1⟩ ∧
    beginn .n1982 .berufskrankheit true .ja ⟨1960, 1, 1⟩ ⟨1982, 12, 31⟩ = .fruehestens ⟨1982, 1, 1⟩ ∧
    beginn .n1982 .berufskrankheit false .ja ⟨1960, 1, 1⟩ ⟨1983, 1, 1⟩ = .ab ⟨1983, 1, 1⟩ ∧
    beginn .n1986 .berufskrankheit true .ja ⟨1960, 1, 1⟩ ⟨1986, 12, 31⟩ = .fruehestens ⟨1986, 1, 1⟩ ∧
    beginn .n1986 .berufskrankheit true .ja ⟨1960, 1, 1⟩ ⟨1987, 1, 1⟩ = .ab ⟨1987, 1, 1⟩ ∧
    beginn .n1988 .arbeitsunfall false .ja ⟨1960, 1, 1⟩ ⟨1988, 12, 31⟩ = .fruehestens ⟨1988, 1, 1⟩ ∧
    beginn .n1988 .arbeitsunfall true .ja ⟨1960, 1, 1⟩ ⟨1989, 1, 1⟩ = .offen ∧
    beginn .n1988 .berufskrankheit false .ja ⟨1960, 1, 1⟩ ⟨1989, 1, 2⟩ = .offen ∧
    beginn .n1988 .berufskrankheit true .ja ⟨1960, 1, 1⟩ ⟨1989, 1, 3⟩ = .ab ⟨1989, 1, 3⟩ ∧
    beginn .n1988 .arbeitsunfall false .ja ⟨1960, 1, 1⟩ ⟨1989, 1, 3⟩ = .ab ⟨1989, 2, 1⟩ ∧
    beginn .n1990 .arbeitsunfall false .ja ⟨1980, 1, 1⟩ ⟨1990, 12, 31⟩ = .fruehestens ⟨1990, 1, 1⟩ ∧
    beginn .n1990 .arbeitsunfall false .ja ⟨1980, 1, 1⟩ ⟨1991, 1, 1⟩ = .ab ⟨1991, 2, 1⟩ ∧
    beginn .n1990 .arbeitsunfall false .ja ⟨1976, 12, 31⟩ ⟨2026, 1, 1⟩ = .nichtErfasst ∧
    beginn .n1990 .arbeitsunfall false .ja ⟨1977, 1, 1⟩ ⟨2026, 1, 1⟩ = .ab ⟨2026, 2, 1⟩ ∧
    beginn .n1990Juli .berufskrankheit false .ja ⟨1960, 1, 1⟩ ⟨1991, 6, 30⟩ = .fruehestens ⟨1990, 7, 1⟩ ∧
    beginn .n1990Juli .berufskrankheit true .ja ⟨1960, 1, 1⟩ ⟨1991, 7, 1⟩ = .offen ∧
    beginn .n1990Juli .berufskrankheit true .ja ⟨1960, 1, 1⟩ ⟨1991, 7, 2⟩ = .ab ⟨1991, 7, 2⟩ ∧
    beginn .n1969 .berufskrankheit false .ja ⟨1955, 12, 31⟩ ⟨2026, 1, 1⟩ = .nichtErfasst ∧
    beginn .n1969 .berufskrankheit false .ja ⟨1956, 1, 1⟩ ⟨2026, 1, 1⟩ = .ab ⟨2026, 2, 1⟩ := by decide +kernel

/-- Was eine Novelle nicht regelt, die verneinte und die offene Voraussetzung. -/
theorem asvg_nachtrag_nicht_erfasst :
    beginn .n1962 .berufskrankheit true .ja ⟨1960, 1, 1⟩ ⟨2026, 1, 1⟩ = .nichtErfasst ∧
    beginn .n1969 .berufskrankheit true .ja ⟨1960, 1, 1⟩ ⟨2026, 1, 1⟩ = .nichtErfasst ∧
    beginn .n1977 .arbeitsunfall true .ja ⟨1960, 1, 1⟩ ⟨2026, 1, 1⟩ = .nichtErfasst ∧
    beginn .n1990 .arbeitsunfall true .ja ⟨1980, 1, 1⟩ ⟨2026, 1, 1⟩ = .nichtErfasst ∧
    beginn .n1990 .berufskrankheit false .ja ⟨1980, 1, 1⟩ ⟨2026, 1, 1⟩ = .nichtErfasst ∧
    beginn .n1980 .berufskrankheit false .ja ⟨1960, 1, 1⟩ ⟨2026, 1, 1⟩ = .nichtErfasst ∧
    beginn .n1977 .berufskrankheit false .nein ⟨1960, 1, 1⟩ ⟨2026, 1, 1⟩ = .nichtErfasst ∧
    beginn .n1977 .berufskrankheit false .offen ⟨1960, 1, 1⟩ ⟨2026, 1, 1⟩ = .offen := by decide +kernel

/-! ## Begünstigte Personen: neu erworbene oder erhöhte Pensionen (§ 502 in den Fassungen 1962 bis 1990) -/

/-- Die Novelle, die § 502 geändert hat. -/
inductive Novelle502 where
  /-- 9. Novelle 1962: nur Erhöhung bestehender Ansprüche. -/
  | n1962
  | n1967
  | n1977
  | n1986
  | n1988
  | n1990
  deriving DecidableEq, Repr

/-- Kalenderjahr des Inkrafttretens. -/
def jahr502 : Novelle502 → Nat
  | .n1962 => 1962
  | .n1967 => 1967
  | .n1977 => 1977
  | .n1986 => 1986
  | .n1988 => 1988
  | .n1990 => 1990

/-- Nächster Werktag nach einem Wochenende (31. 12. 1967 Sonntag, 31. 12. 1977 und 1988 Samstag), sonst der 31. Dezember. -/
def offenBis502 : Novelle502 → Datum
  | .n1967 => ⟨1968, 1, 2⟩
  | .n1977 => ⟨1978, 1, 2⟩
  | .n1988 => ⟨1989, 1, 2⟩
  | n => ⟨jahr502 n, 12, 31⟩

/-- Beginn: rechtzeitig (bis 31. Dezember des Jahres) ab dem 1. Jänner; später bei neu erworbenem Anspruch ab dem Tag nach dem Antrag
    (1990 ab dem folgenden Monatsersten), bei der Erhöhung bestehender Ansprüche ab dem folgenden Monatsersten. `erhoehung`: es geht um
    einen am 31. Dezember davor schon bestehenden Anspruch. `voraussetzung`: der Anspruch bzw. die Erhöhung beruht erst auf der Neufassung.
    @key 10008147/art6@NOR12160994/abs25
    @key 10008147/art2@NOR12161017/abs10/satz1
    @key 10008147/art2@NOR12161017/abs11
    @key 10008147/art6@NOR12161050/abs23/satz1
    @key 10008147/art6@NOR12161050/abs24
    @key 10008147/art6@NOR12161092/abs14/satz1
    @key 10008147/art6@NOR12161092/abs15
    @key 10008147/art6@NOR12161097/abs15/satz1
    @key 10008147/art6@NOR12161097/abs16
    @key 10008147/art6@NOR12161104/abs12/satz1
    @key 10008147/art6@NOR12161104/abs13 -/
def beginn502 (n : Novelle502) (erhoehung : Bool) (voraussetzung : Wertung) (antrag : Datum) : Beginn :=
  if n = .n1962 ∧ erhoehung = false then .nichtErfasst
  else match voraussetzung with
    | .nein => .nichtErfasst
    | .offen => .offen
    | .ja => fristBeginn (.ab ⟨jahr502 n, 1, 1⟩) ⟨jahr502 n, 12, 31⟩ (offenBis502 n)
        (if erhoehung || n == .n1990 then folgenderMonatserster antrag else Datum.folgetag antrag) antrag

/-- Fristgrenzen aller Fassungen und die beiden Arten des verspäteten Beginns. -/
theorem asvg_beguenstigte_alt_beispiele :
    beginn502 .n1962 true .ja ⟨1962, 12, 31⟩ = .ab ⟨1962, 1, 1⟩ ∧ beginn502 .n1962 false .ja ⟨1962, 12, 31⟩ = .nichtErfasst ∧
    beginn502 .n1967 false .ja ⟨1967, 12, 31⟩ = .ab ⟨1967, 1, 1⟩ ∧ beginn502 .n1967 false .ja ⟨1968, 1, 1⟩ = .offen ∧
    beginn502 .n1967 false .ja ⟨1968, 1, 2⟩ = .offen ∧ beginn502 .n1967 false .ja ⟨1968, 1, 3⟩ = .ab ⟨1968, 1, 4⟩ ∧
    beginn502 .n1967 true .ja ⟨1968, 1, 3⟩ = .ab ⟨1968, 2, 1⟩ ∧
    beginn502 .n1977 false .ja ⟨1977, 12, 31⟩ = .ab ⟨1977, 1, 1⟩ ∧ beginn502 .n1977 false .ja ⟨1978, 1, 2⟩ = .offen ∧
    beginn502 .n1986 false .ja ⟨1986, 12, 31⟩ = .ab ⟨1986, 1, 1⟩ ∧ beginn502 .n1986 false .ja ⟨1987, 1, 1⟩ = .ab ⟨1987, 1, 2⟩ ∧
    beginn502 .n1988 false .ja ⟨1989, 1, 1⟩ = .offen ∧ beginn502 .n1988 false .ja ⟨2026, 12, 31⟩ = .ab ⟨2027, 1, 1⟩ ∧
    beginn502 .n1990 false .ja ⟨1990, 12, 31⟩ = .ab ⟨1990, 1, 1⟩ ∧ beginn502 .n1990 false .ja ⟨1991, 1, 1⟩ = .ab ⟨1991, 2, 1⟩ ∧
    beginn502 .n1986 true .ja ⟨2026, 12, 30⟩ = .ab ⟨2027, 1, 1⟩ ∧
    beginn502 .n1977 false .ja ⟨1978, 1, 3⟩ = .ab ⟨1978, 1, 4⟩ ∧
    beginn502 .n1988 false .ja ⟨1988, 12, 31⟩ = .ab ⟨1988, 1, 1⟩ ∧ beginn502 .n1988 false .ja ⟨1989, 1, 2⟩ = .offen ∧
    beginn502 .n1988 false .ja ⟨1989, 1, 3⟩ = .ab ⟨1989, 1, 4⟩ ∧
    beginn502 .n1967 false .nein ⟨1967, 1, 1⟩ = .nichtErfasst ∧ beginn502 .n1967 false .offen ⟨1967, 1, 1⟩ = .offen := by
  decide +kernel

/-- Zu welchem Zeitpunkt die Leistungsvoraussetzungen geprüft werden: bei Auswanderung und noch im Ausland zum Eintritt des
    Versicherungsfalles, sonst zum Stichtag.
    @key 10008147/art2@NOR12161017/abs10/satz2
    @key 10008147/art6@NOR12161050/abs23/satz2
    @key 10008147/art6@NOR12161092/abs14/satz2
    @key 10008147/art6@NOR12161097/abs15/satz2
    @key 10008147/art6@NOR12161104/abs12/satz2 -/
def pruefzeitpunktAlt (nochImAuslandWegenAuswanderung : Bool) : NachantraegeAltfaelle547.Pruefzeitpunkt :=
  NachantraegeAltfaelle547.pruefzeitpunkt nochImAuslandWegenAuswanderung

/-- Beide Fälle. -/
theorem asvg_pruefzeitpunkt_alt_beispiele :
    pruefzeitpunktAlt true = .eintrittVersicherungsfall ∧ pruefzeitpunktAlt false = .stichtag := by decide

/-! ## Weitere Antragsrechte ohne Endfrist (Novellen 1978 bis 1990) -/

/-- Die Übergangsregel, nach der auf Antrag neu bemessen oder erstmals geleistet wird. -/
inductive Altregel where
  /-- 40. Novelle, Abs 5: Anspruch erst durch die neuen §§ 235 und 236, Versicherungsfall vor 1985. -/
  | a1984abs5
  /-- 40. Novelle, Abs 14: § 181 Abs 2 auf schon bestehende Ansprüche (Antrag bei der Sozialversicherungsanstalt der Bauern). -/
  | a1984abs14
  /-- BGBl. Nr. 684/1978 Abs 7: § 252 Abs 1 (Kindeseigenschaft) auf ältere Fälle. -/
  | a1978abs7
  /-- BGBl. Nr. 684/1978 Abs 9: § 264 Abs 1 lit a auf Hinterbliebenenpensionen mit Stichtag 1978. -/
  | a1978abs9
  /-- BGBl. Nr. 609/1987 Abs 10: § 229 Abs 1 Z 2 lit b auf am 31. Dezember 1986 bestehende Ansprüche. -/
  | a1987abs10
  /-- BGBl. Nr. 642/1989 Abs 6: § 292 Abs 9 (Ausgleichszulage) bei Stichtag vor 1990. -/
  | a1989abs6
  /-- BGBl. Nr. 642/1989 Abs 7: § 294 Abs 3 zweiter Satz auf bestehende Ansprüche. -/
  | a1989abs7
  /-- BGBl. Nr. 642/1989 Abs 11: § 251 Abs 4 zweiter Satz auf bestehende Ansprüche. -/
  | a1989abs11
  deriving DecidableEq, Repr

/-- Tag, ab dem bei rechtzeitigem Antrag frühestens geleistet wird (642/1989 Abs 7 nennt den 1. Jänner 1989). -/
def inkraftAlt : Altregel → Datum
  | .a1984abs5 | .a1984abs14 => ⟨1985, 1, 1⟩
  | .a1978abs7 | .a1978abs9 => ⟨1979, 1, 1⟩
  | .a1987abs10 => ⟨1987, 1, 1⟩
  | .a1989abs6 | .a1989abs11 => ⟨1990, 1, 1⟩
  | .a1989abs7 => ⟨1989, 1, 1⟩

/-- Letzter Tag der Antragsfrist für den früheren Beginn. -/
def fristEndeAlt : Altregel → Datum
  | .a1984abs5 | .a1984abs14 => ⟨1985, 12, 31⟩
  | .a1978abs7 => ⟨1979, 12, 31⟩
  | .a1978abs9 => ⟨1980, 12, 31⟩
  | .a1987abs10 => ⟨1988, 12, 31⟩
  | .a1989abs6 | .a1989abs7 | .a1989abs11 => ⟨1990, 12, 31⟩

/-- Nächster Werktag, wenn das Fristende auf ein Wochenende fällt (31. 12. 1988 Samstag). -/
def offenBisAlt : Altregel → Datum
  | .a1987abs10 => ⟨1989, 1, 2⟩
  | r => fristEndeAlt r

/-- Beginn auf Antrag: rechtzeitig frühestens ab dem Tag der Regel, später ab dem folgenden Monatsersten. `voraussetzung` fasst zusammen,
    dass der Fall unter den Absatz passt (Anspruch, Stichtag, Versicherungsfall und bei Abs 14 von 1984 die Antragstelle).
    @key 10008147/art4@NOR12161083/abs5
    @key 10008147/art4@NOR12161083/abs14
    @key 10008147/art6@NOR12161059/abs7
    @key 10008147/art6@NOR12161059/abs9
    @key 10008147/art6@NOR12161097/abs10
    @key 10008147/art6@NOR12161104/abs6
    @key 10008147/art6@NOR12161104/abs7
    @key 10008147/art6@NOR12161104/abs11 -/
def beginnAlt (r : Altregel) (voraussetzung : Wertung) (antrag : Datum) : Beginn :=
  match voraussetzung with
  | .nein => .nichtErfasst
  | .offen => .offen
  | .ja => fristBeginn (.fruehestens (inkraftAlt r)) (fristEndeAlt r) (offenBisAlt r) (folgenderMonatserster antrag) antrag

/-- Jede Regel am letzten Tag ihrer Frist und am Tag danach; das Wochenende 1988; verneinte und offene Voraussetzung. -/
theorem asvg_altregel_beispiele :
    beginnAlt .a1984abs5 .ja ⟨1985, 12, 31⟩ = .fruehestens ⟨1985, 1, 1⟩ ∧ beginnAlt .a1984abs5 .ja ⟨1986, 1, 1⟩ = .ab ⟨1986, 2, 1⟩ ∧
    beginnAlt .a1984abs14 .ja ⟨1985, 12, 31⟩ = .fruehestens ⟨1985, 1, 1⟩ ∧ beginnAlt .a1984abs14 .ja ⟨2026, 12, 30⟩ = .ab ⟨2027, 1, 1⟩ ∧
    beginnAlt .a1978abs7 .ja ⟨1979, 12, 31⟩ = .fruehestens ⟨1979, 1, 1⟩ ∧ beginnAlt .a1978abs7 .ja ⟨1980, 1, 1⟩ = .ab ⟨1980, 2, 1⟩ ∧
    beginnAlt .a1978abs9 .ja ⟨1980, 12, 31⟩ = .fruehestens ⟨1979, 1, 1⟩ ∧ beginnAlt .a1978abs9 .ja ⟨1981, 1, 1⟩ = .ab ⟨1981, 2, 1⟩ ∧
    beginnAlt .a1987abs10 .ja ⟨1988, 12, 31⟩ = .fruehestens ⟨1987, 1, 1⟩ ∧ beginnAlt .a1987abs10 .ja ⟨1989, 1, 1⟩ = .offen ∧ beginnAlt .a1987abs10 .ja ⟨1989, 1, 2⟩ = .offen ∧
    beginnAlt .a1987abs10 .ja ⟨1989, 1, 3⟩ = .ab ⟨1989, 2, 1⟩ ∧
    beginnAlt .a1989abs6 .ja ⟨1990, 12, 31⟩ = .fruehestens ⟨1990, 1, 1⟩ ∧ beginnAlt .a1989abs6 .ja ⟨1991, 1, 1⟩ = .ab ⟨1991, 2, 1⟩ ∧
    beginnAlt .a1989abs7 .ja ⟨1990, 12, 31⟩ = .fruehestens ⟨1989, 1, 1⟩ ∧ beginnAlt .a1989abs7 .ja ⟨1991, 1, 1⟩ = .ab ⟨1991, 2, 1⟩ ∧
    beginnAlt .a1989abs11 .ja ⟨1990, 12, 31⟩ = .fruehestens ⟨1990, 1, 1⟩ ∧ beginnAlt .a1989abs11 .ja ⟨1991, 1, 1⟩ = .ab ⟨1991, 2, 1⟩ ∧
    beginnAlt .a1984abs5 .nein ⟨2026, 1, 1⟩ = .nichtErfasst ∧ beginnAlt .a1984abs5 .offen ⟨2026, 1, 1⟩ = .offen := by decide +kernel

/-- BGBl. Nr. 294/1990 Abs 9: Ist eine Beitragsgrundlage aus der gewerblichen Versicherung vor 1987 (§ 17 Abs 5 lit a GSPVG oder § 25 Abs 5
    Z 1 GSVG) für die Bemessung maßgebend (`massgebend`), wird auf Antrag jene nach § 25a Abs 3 und 4 GSVG herangezogen. Beide Beträge sind
    Eingabe.
    @key 10008147/art6@NOR12161107/abs9 -/
def beitragsgrundlage294 (massgebend : Wertung) (antrag : Bool) (bisher nachNeuerRegel : Nat) : Option Nat :=
  match massgebend with
  | .offen => none
  | .nein => some bisher
  | .ja => some (if antrag then nachNeuerRegel else bisher)

/-- Abs 10: auch für am 30. Juni 1990 zuerkannte Leistungen (`voraussetzung`); eine Erhöhung gebührt ab 1. Juli 1990. Was bei einem erst
    später gestellten Antrag gilt, sagt der Absatz nicht: offen.
    @key 10008147/art6@NOR12161107/abs10 -/
def beginn294 (voraussetzung : Wertung) (antrag : Datum) : Beginn :=
  match voraussetzung with
  | .nein => .nichtErfasst
  | .offen => .offen
  | .ja => if Datum.le antrag ⟨1990, 7, 1⟩ then .fruehestens ⟨1990, 7, 1⟩ else .offen

/-- Neue Grundlage nur mit Antrag; der späte Antrag bleibt beim Beginn offen. -/
theorem asvg_beitragsgrundlage294_beispiele :
    beitragsgrundlage294 .ja true 100 120 = some 120 ∧ beitragsgrundlage294 .ja false 100 120 = some 100 ∧
    beitragsgrundlage294 .nein true 100 120 = some 100 ∧ beitragsgrundlage294 .offen true 100 120 = none ∧
    beginn294 .ja ⟨1990, 7, 1⟩ = .fruehestens ⟨1990, 7, 1⟩ ∧ beginn294 .ja ⟨1990, 7, 2⟩ = .offen ∧
    beginn294 .nein ⟨1990, 7, 1⟩ = .nichtErfasst ∧ beginn294 .offen ⟨1990, 7, 1⟩ = .offen := by decide +kernel

/-! ## Integritätsabgeltung für Unfälle vor 1990 -/

/-- § 213a gilt auf Antrag auch für Versicherungsfälle vor dem 1. Jänner 1990, wenn sich der Zustand seither nicht wesentlich gebessert
    hat; die übrigen Voraussetzungen sind die des § 213a. Für spätere Versicherungsfälle ist das nicht die Regel (`none`).
    @key 10008147/art6@NOR12161104/abs10 -/
def integritaetAltfall (tag versicherungsfall : Datum) (antrag : Bool) (keineBesserung : Wertung)
    (fall : Integritaetsabgeltung213a.Fall) : Option Wertung :=
  if Datum.le ⟨1990, 1, 1⟩ versicherungsfall then none
  else if !antrag then some .nein
  else some (Wertung.und keineBesserung (Integritaetsabgeltung213a.anspruch tag fall))

/-- Unfall am 31. 12. 1989 gehört dazu, am 1. 1. 1990 nicht; ohne Antrag, mit Besserung oder ohne grobe Fahrlässigkeit kein Anspruch,
    eine ungeklärte Besserung bleibt offen, und gerechnet wird § 213a erst ab 2020. -/
theorem asvg_213a_altfall_beispiele :
    integritaetAltfall ⟨2026, 1, 1⟩ ⟨1989, 12, 31⟩ true .ja Integritaetsabgeltung213a.musterfall = some .ja ∧
    integritaetAltfall ⟨2026, 1, 1⟩ ⟨1990, 1, 1⟩ true .ja Integritaetsabgeltung213a.musterfall = none ∧
    integritaetAltfall ⟨2026, 1, 1⟩ ⟨1960, 1, 1⟩ false .ja Integritaetsabgeltung213a.musterfall = some .nein ∧
    integritaetAltfall ⟨2026, 1, 1⟩ ⟨1960, 1, 1⟩ true .nein Integritaetsabgeltung213a.musterfall = some .nein ∧
    integritaetAltfall ⟨2026, 1, 1⟩ ⟨1960, 1, 1⟩ true .offen Integritaetsabgeltung213a.musterfall = some .offen ∧
    integritaetAltfall ⟨2026, 1, 1⟩ ⟨1960, 1, 1⟩ true .ja
      { Integritaetsabgeltung213a.musterfall with grobFahrlaessig := .nein } = some .nein ∧
    integritaetAltfall ⟨2019, 12, 31⟩ ⟨1960, 1, 1⟩ true .ja Integritaetsabgeltung213a.musterfall = some .offen := by decide

end AustrianLawLean.ASVG.NachtraegeNovellen
