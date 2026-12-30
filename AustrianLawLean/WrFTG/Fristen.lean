import AustrianLawLean.Foerdertransparenz.Fristen

/-!
# Wiener Fördertransparenzgesetz: Mitteilungs-, Vollständigkeits-, Lösch- und Veröffentlichungsfristen

Fassung: RIS, geltende Fassungen am 30. Dezember 2026. Das Gesetz stammt in der Grundfassung aus dem Jahr 2021 (LGBl. Nr. 35/2021, Beginn
des Volltexts 14. Juli 2021). Die Änderungen des Jahres 2025 stehen im RIS als LGBl. Nr. 39/2025 (§ 5, in Kraft ab 1. September 2025) und
LGBl. Nr. 53/2025 vom 18. November 2025 (§ 3 „entfällt“; §§ 14, 15, 17 und 19 seit 19. November 2025). Dokumentnummern: § 5 `LWI40017711`,
§ 14 `LWI40017801`, § 15 `LWI40017802`, § 17 `LWI40017804`, § 19 `LWI40017794`. Die Fassung von § 19 Abs 2 (Stichtag § 4) ist nicht geprüft,
ob sie auf das Inkrafttreten der Grundfassung oder der Änderung von 2025 verweist.

Wortlaut, auf den sich die Sätze stützen:
* § 15 Abs 1: „Die Mitteilung hat unverzüglich oder wenn dies unzumutbar ist, spätestens innerhalb von 14 Tagen ab der Gewährung bzw.
  ab Aus- oder Rückzahlung der Förderung elektronisch an den Bundesminister für Finanzen […] zu erfolgen.“ Ausgenommen sind
  „Entschädigungen gemäß § 7 Abs. 1 Z 6“ und Daten nach „§ 23 Abs. 1 Z 3 TDBG 2012“. Der Satz gilt für leistende Stellen, deren gesamte Gebarung der Rechnungshof-Kontrolle unterliegt (§ 11, Paraphrase).
* § 14 Abs 3 und § 15 Abs 4: „bis spätestens 1. März eines jeden Kalenderjahres für das jeweils vorangegangene Kalenderjahr“ die
  Vollständigkeit bestätigen.
* § 17 Abs 8: „spätestens 10 Jahre nach der Beendigung der vollständigen Abwicklung der Förderung zu löschen“, sofern keine rechtliche
  Verpflichtung dem entgegensteht und eine selektive frühere Löschung gemäß Abs. 4 Z 4 nicht stattfindet.
* § 5 Abs 3: Veröffentlichung „für eine Dauer von maximal zehn Jahren“.
* § 19 Abs 2: „§ 4 ist ausschließlich auf nach Inkrafttreten dieses Gesetzes beschlossene Förderprogramme anzuwenden.“

## Geltungsbeginn

Die Sätze über Meldung und Vollständigkeit gelten ab dem 19. November 2025 (LGBl. Nr. 53/2025). Für Ereignisse davor antwortet
`mitteilungPflicht` mit `offen`: Das RIS nennt für § 15 keine frühere Fassung, und ob eine frühere Vorschrift galt, ist nicht geprüft.
Die Höchstdauer des § 5 Abs 3 gilt in der Fassung seit 1. September 2025; für Veröffentlichungen davor ist die Frage `offen`.
Das Inkrafttreten für § 4 (Stichtag des § 19 Abs 2) ist nicht geklärt; `richtlinienPflicht` gibt vor dem 19. November 2025 `offen`.

## Rechtsprechung

Wortsuche im RIS am 30. Dezember 2026 (‚Fördertransparenzgesetz‘ bei Justiz, VwGH, LVwG und VfGH): keine Treffer. Die Lesarten dieses Moduls sind solche des Modells.

## Annahmen

* Ein Fristende auf einem freien Tag ist offen zwischen dem rechnerischen und dem nächsten Werktag (siehe
  `AustrianLawLean.Foerdertransparenz.Fristen`).
* Zeiträume in Jahren: vom Jahrestag bis zum nächsten Werktag `offen` (ebenda).
* Der Beginn der Zehn-Jahres-Frist des § 5 Abs 3 ist der Tag der Veröffentlichung.

## Nicht modelliert

* Vorausgesetzt ist eine Förderung nach § 7; die Ausschlüsse des § 7 Abs 6 sind nicht geprüft. Ob eine Förderung durch Gesetz oder
  Verordnung hinreichend geregelt ist (§ 4 Abs 4), ist eine Eingabe.

* § 2 (Begriffe), § 6 (Auswertungen ohne Personenbezug), § 7 bis § 13 (Förderungsarten, Leistungsempfänger, leistungsdefinierende und
  leistende Stellen, Rechtsträger): Begriffe und Zuständigkeiten, keine Frist. Die Bedingung des § 11 (Kontrolle der gesamten
  Gebarung durch den Rechnungshof) ist als Eingabe `kontrolle` bei Mitteilung und Vollständigkeitserklärung berücksichtigt.
* § 4 Abs 1 bis 4 (Förderrichtlinien, Mindestinhalte, Veröffentlichung): der Inhalt der Richtlinie ist keine Rechnung; nur der Stichtag des
  Abs 2 ist modelliert (`richtlinienPflicht`).
* § 5 Abs 1, 2, 4 und 5 (Förderbericht, Inhalte, Ausnahmen für personenbezogene Veröffentlichung, Rückzahlungen): der Bericht ist jährlich
  ohne Termin im Wortlaut; die Ausnahmen in Abs 4 sind Tatfragen.
* § 14 Abs 1 und 2 (Leistungsangebote), § 15 Abs 2 und 3 (Datensätze; Richtigstellung „bis zum Ablauf des Monats“, eine Monatsfrist, nicht
  gerechnet), § 16 (Abfrage vor Gewährung, keine Frist), § 17 Abs 1 bis 7 und 9 (Verarbeitung, Schutzmaßnahmen, Zwecke).
* § 19 Abs 3 (Förderbericht für das Kalenderjahr 2022 „spätestens im Jahr 2023“): eine einmalige Frist, die abgelaufen ist; ohne Wirkung für heute.
* § 18 (Verweise auf Bundesrecht in der dort genannten Fassung): nur als Grundlage, nicht geprüft.

Keine Rechtsauskunft. Siehe README.

## Stellen ohne eigene Rechnung

@nicht-modelliert 20000634/p5/abs1: jährlicher Förderbericht ohne Termin
@nicht-modelliert 20000634/p5/abs2/satz1: Inhalt des Förderberichts
@nicht-modelliert 20000634/p5/abs2/z1-4: Angaben im Förderbericht
@nicht-modelliert 20000634/p5/abs2/z2a: Angabe im Förderbericht
@nicht-modelliert 20000634/p5/abs4/satz1: zusammengefasste Angabe bei den Förderungen der Z 1 bis 5
@nicht-modelliert 20000634/p5/abs4/z1-5: Fälle der zusammengefassten Angabe, Tatfragen
@nicht-modelliert 20000634/p5/abs5: Darstellung rückbezahlter Beträge
@nicht-modelliert 20000634/p14/abs1: Zweck der Leistungsangebote
@nicht-modelliert 20000634/p14/abs2/satz1-2: Erfassung ohne Frist, Verweis auf Bundesrecht
@nicht-modelliert 20000634/p15/abs2: Inhalt der Datensätze nach dem TDBG 2012
@nicht-modelliert 20000634/p15/abs3/satz1-2: Richtigstellung bis zum Ablauf des Monats, Monatsfrist nicht gerechnet
@nicht-modelliert 20000634/p17/abs1/satz1-2: Ermächtigung zur Verarbeitung
@nicht-modelliert 20000634/p17/abs1/z1-13: Datenkategorien
@nicht-modelliert 20000634/p17/abs2/satz1: Verarbeitung besonderer Datenkategorien
@nicht-modelliert 20000634/p17/abs2/z1-5: Bedingungen dafür, datenschutzrechtliche Wertungen
@nicht-modelliert 20000634/p17/abs3/satz1: Daten über Straftaten
@nicht-modelliert 20000634/p17/abs3/z1-2: Bedingungen dafür
@nicht-modelliert 20000634/p17/abs4/satz1-2: Schutzmaßnahmen
@nicht-modelliert 20000634/p17/abs4/z1-4: Katalog der Schutzmaßnahmen
@nicht-modelliert 20000634/p17/abs5/satz1-2: Datenübermittlungen
@nicht-modelliert 20000634/p17/abs6: Berechtigung zur Beurteilung
@nicht-modelliert 20000634/p17/abs7/satz1: Verarbeitungszweck
@nicht-modelliert 20000634/p17/abs7/z1-5: Bestandteile des Zwecks
@nicht-modelliert 20000634/p17/abs9: Ermächtigung für Eintragungen
@nicht-modelliert 20000634/p19/abs3: einmalige Frist für den Förderbericht 2022, abgelaufen

-/

namespace AustrianLawLean.WrFTG.Fristen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende)
open AustrianLawLean.Foerdertransparenz.Fristen

/-- Inkrafttreten der heutigen Fassung der §§ 14, 15 und 17 (LGBl. Nr. 53/2025) nach den Angaben des RIS.

@nicht-modelliert 20000634/p19/abs1: Inkrafttreten der Grundfassung; gerechnet wird mit der Fassung von 2025 -/
def inKrafttreten : Datum := ⟨2025, 11, 19⟩

/-- Beginn der Höchstdauer-Fassung des § 5 Abs 3 (LGBl. Nr. 39/2025). -/
def veroeffentlichungsFassung : Datum := ⟨2025, 9, 1⟩

/-- Besteht für eine Förderung, die am Tag `ereignis` gewährt oder ausgezahlt wurde, die Pflicht zur Leistungsmitteilung nach § 15?
    Die Eingaben: `kontrolle` (die leistende Stelle unterliegt der Rechnungshof-Kontrolle, § 11) und `ausgenommen` (Entschädigung nach § 7 Abs 1
    Z 6 oder Übermittlung nach § 23 Abs 1 Z 3 TDBG 2012; der Aufrufer fasst zusammen). `nein`, wenn eine Eingabe die Pflicht ausschließt;
    `ja` nur, wenn die Kontrolle ja und die Ausnahme nein ist und das Ereignis nach dem Inkrafttreten liegt; sonst `offen`.

@key 20000634/p15/abs1/satz1 -/
def mitteilungPflicht (ereignis : Datum) (kontrolle ausgenommen : Wertung) : Wertung :=
  match kontrolle, ausgenommen with
  | .nein, _ => .nein
  | _, .ja => .nein
  | .ja, .nein => if ereignis.toTag < inKrafttreten.toTag then .offen else .ja
  | _, _ => .offen

/-- Rechtzeitigkeit der Leistungsmitteilung nach § 15 Abs 1 (14 Tage). `none`: keine Pflicht (`mitteilungPflicht` ist `nein`); `offen`,
    wenn die Pflicht offen ist; sonst `mitteilungRechtzeitig` des gemeinsamen Moduls.

@key 20000634/p15/abs1/satz2 -/
def mitteilungRechtzeitigWien (ereignis meldung : Datum) (kontrolle ausgenommen unverzueglich : Wertung) : Option Wertung :=
  match mitteilungPflicht ereignis kontrolle ausgenommen with
  | .nein => none
  | .offen => some .offen
  | .ja => some (mitteilungRechtzeitig ereignis meldung unverzueglich)

/-- Vollständigkeitserklärung für das Kalenderjahr `jahr`: § 15 Abs 4 (Mitteilungen) und § 14 Abs 3 (Leistungsangebote), beide bis 1. März
    des Folgejahres. Ergebnis: ob die Erklärung geschuldet ist, und das Fristende. `kontrolle`: die leistende Stelle unterliegt mit ihrer
    gesamten Gebarung der Kontrolle durch den Rechnungshof (§ 11); ohne sie `none`. Für Jahre vor 2025 ist die frühere Fassung nicht
    gelesen: `offen`.

@key 20000634/p14/abs3
@key 20000634/p15/abs4 -/
def vollstaendigkeitWien (jahr : Nat) (kontrolle : Wertung) : Option (Wertung × Ende) :=
  match kontrolle with
  | .nein => none
  | k => some (if jahr < 2025 then .offen else k, vollstaendigkeitEnde jahr)

/-- Höchstfrist „spätestens 10 Jahre nach der Beendigung der vollständigen Abwicklung“ (§ 17 Abs 8): `ja` nach dem spätesten Ende, wenn
    keine Ausnahme gilt; `nein` vor dem Jahrestag; dazwischen `offen`. `ausnahme` fasst zusammen: eine rechtliche Verpflichtung, die dem entgegensteht,
    oder eine selektive frühere Löschung nach Abs 4 Z 4, die schon erfolgt ist.

@key 20000634/p17/abs8 -/
def hoechstfristDaten (beendet heute : Datum) (ausnahme : Wertung) : Wertung :=
  hoechstfristUeberschritten beendet heute 10 ausnahme

/-- Die Höchstdauer der Veröffentlichung „für eine Dauer von maximal zehn Jahren“ (§ 5 Abs 3): `ja` vor dem Jahrestag, `nein`
    nach dem spätesten Ende, dazwischen `offen`. Für Veröffentlichungen vor dem 1. September 2025 (frühere Fassung, nicht gelesen) `offen`.

@key 20000634/p5/abs3/satz1-2 -/
def veroeffentlichungHoechstdauer (veroeffentlicht heute : Datum) : Wertung :=
  if veroeffentlicht.toTag < veroeffentlichungsFassung.toTag then .offen
  else hoechstdauerEingehalten veroeffentlicht heute 10

/-- Sind für ein Förderprogramm, das am Tag `beschlossen` beschlossen wurde, Förderrichtlinien zu erstellen (§ 4 Abs 1)?
    `gesetzlichGeregelt`: die Förderungen sind durch Gesetz oder Verordnung schon hinreichend geregelt (§ 4 Abs 4) — dann `nein`.
    Sonst `ja` am oder nach dem 19. November 2025 (§ 19 Abs 2; Annahme: „nach Inkrafttreten“ schließt den Tag des Inkrafttretens ein);
    davor `offen`, weil nicht geklärt ist, auf welches Inkrafttreten § 19 Abs 2 verweist (siehe Kopf).

@key 20000634/p19/abs2 -/
def richtlinienPflicht (beschlossen : Datum) (gesetzlichGeregelt : Wertung) : Wertung :=
  Wertung.und (if beschlossen.toTag < inKrafttreten.toTag then .offen else .ja) (Wertung.nicht gesetzlichGeregelt)

/-! ## Beispiele und Gegenbeispiele -/

/-- Mit Rechnungshof-Kontrolle und ohne Ausnahme gilt die Pflicht ab dem 19. November 2025; davor `offen`. Ohne Kontrolle gilt sie nicht. -/
example : mitteilungPflicht ⟨2025, 11, 18⟩ .ja .nein = .offen := by decide +kernel
example : mitteilungPflicht ⟨2025, 11, 19⟩ .ja .nein = .ja := by decide +kernel
example : mitteilungPflicht ⟨2025, 11, 19⟩ .nein .nein = .nein := by decide +kernel
example : mitteilungPflicht ⟨2025, 11, 19⟩ .ja .ja = .nein := by decide +kernel

/-- Gewährung am Dienstag, 1. September 2026: am 16. September verspätet, am 15. September rechtzeitig, wenn unverzüglich. -/
example : mitteilungRechtzeitigWien ⟨2026, 9, 1⟩ ⟨2026, 9, 16⟩ .ja .nein .offen = some .nein := by decide +kernel
example : mitteilungRechtzeitigWien ⟨2026, 9, 1⟩ ⟨2026, 9, 15⟩ .ja .nein .ja = some .ja := by decide +kernel
example : mitteilungRechtzeitigWien ⟨2025, 11, 18⟩ ⟨2025, 11, 25⟩ .ja .nein .ja = some .offen := by decide +kernel
example : mitteilungRechtzeitigWien ⟨2026, 9, 1⟩ ⟨2026, 10, 30⟩ .nein .nein .ja = none := by decide +kernel

/-- Die Vollständigkeitserklärung für 2026 ist bis 1. März 2027 (ein Montag) abzugeben; ohne Kontrolle durch den Rechnungshof keine; für 2024 ist es `offen`. -/
example : vollstaendigkeitWien 2026 .ja = some (.ja, Ende.am (AVG.Fristen.tagNr 2027 3 1)) := by decide +kernel
example : vollstaendigkeitWien 2026 .nein = none := by decide +kernel
example : vollstaendigkeitWien 2026 .offen = some (.offen, Ende.am (AVG.Fristen.tagNr 2027 3 1)) := by decide +kernel
example : (vollstaendigkeitWien 2024 .ja).map Prod.fst = some .offen := by decide +kernel
example : (vollstaendigkeitWien 2025 .ja).map Prod.fst = some .ja := by decide +kernel

/-- Löschung spätestens zehn Jahre nach dem 1. Juni 2026: am 31. Mai 2036 noch nicht erreicht, am 4. Juni 2036 überschritten (ohne Ausnahme). -/
example : hoechstfristDaten ⟨2026, 6, 1⟩ ⟨2036, 5, 31⟩ .nein = .nein := by decide +kernel
example : hoechstfristDaten ⟨2026, 6, 1⟩ ⟨2036, 6, 4⟩ .nein = .ja := by decide +kernel
example : hoechstfristDaten ⟨2026, 6, 1⟩ ⟨2036, 6, 4⟩ .ja = .nein := by decide +kernel

/-- Die Veröffentlichung am 1. Juni 2026 steht am 31. Mai 2036 noch zulässig, am 4. Juni 2036 nicht mehr; für eine Veröffentlichung vor dem 1. September 2025 `offen`. -/
example : veroeffentlichungHoechstdauer ⟨2026, 6, 1⟩ ⟨2036, 5, 31⟩ = .ja := by decide +kernel
example : veroeffentlichungHoechstdauer ⟨2026, 6, 1⟩ ⟨2036, 6, 4⟩ = .nein := by decide +kernel
example : veroeffentlichungHoechstdauer ⟨2025, 8, 1⟩ ⟨2026, 1, 1⟩ = .offen := by decide +kernel

/-- Ein Förderprogramm, das am 18. November 2025 beschlossen wurde, ist `offen`; eines vom 19. November 2025 an fällt unter § 4. -/
example : richtlinienPflicht ⟨2025, 11, 18⟩ .nein = .offen := by decide +kernel
example : richtlinienPflicht ⟨2025, 11, 19⟩ .nein = .ja := by decide +kernel
example : richtlinienPflicht ⟨2025, 11, 19⟩ .ja = .nein := by decide +kernel
example : richtlinienPflicht ⟨2025, 11, 19⟩ .offen = .offen := by decide +kernel

end AustrianLawLean.WrFTG.Fristen
