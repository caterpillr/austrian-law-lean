import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Salzburg: Wettunternehmergesetz, Nachweis, Betriebszeiten und Sperre (§§ 8, 19, 21 Abs 4)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer 20001086, geltende Fassung am 29. Dezember 2026.
Dokumentnummern: § 8 LSB40019367 (ab 1. Juni 2017), § 19 LSB40019378 (ab 1. Juni 2017), § 21 LSB40027229 (ab 1. Mai 2023).
Für § 21 gab es davor eine Fassung (1. Juni 2017 bis 30. April 2023); sie ist nicht Wortlaut-geprüft.

Zitate (wörtlich, gekürzt mit …):
* **§ 8** (LSB40019367): „Der Nachweis der wirtschaftlichen Leistungsfähigkeit ist durch eine Kreditrahmenbestätigung eines in der
  Europäischen Union oder eines in einem nach dem Recht der Europäischen Union gleichgestellten Staat gelegenen Geldinstituts mit
  einer Gültigkeitsdauer von mindestens einem Jahr und in folgender Höhe zu erbringen: 1. für die Ausübung der Tätigkeit als
  Buchmacher: mindestens 300.000 Euro; 2. für die Ausübung der Tätigkeit als Totalisateur oder als Wettvermittler: mindestens
  100.000 Euro.“
* **§ 19 Abs 1** (LSB40019378): „Wettannahmestellen sind in der Zeit zwischen 00:00 und 06:00 Uhr geschlossen zu halten. Befindet
  sich die Wettannahmestelle in der Betriebsanlage eines Gastgewerbebetriebes, so gelten die zulässigen Betriebszeiten für den
  Gastgewerbebetrieb auch für die Wettannahmestelle.“
* **§ 19 Abs 2** (LSB40019378): „Werden sportliche Großereignisse (zB Weltmeisterschaften, olympische Spiele udgl) in einer Zeitzone
  mit mehr als 3 Stunden Abweichung abgehalten, so dürfen Wettannahmestellen auch außerhalb der zulässigen Betriebszeiten 30 Minuten
  vor dem Beginn und bis zu 30 Minuten nach dem Ende einer Veranstaltung im Rahmen dieses Großereignisses betrieben werden.“
* **§ 21 Abs 4** (LSB40027229): „Der Wettunternehmer kann eine Sperre gemäß Abs 3 frühestens nach Ablauf von sechs Monaten mit
  Zustimmung der Landesregierung (Abs 8) wieder aufheben, wenn die Gründe, die zu ihrer Durchführung geführt haben, glaubwürdig,
  objektiv nachvollziehbar und nachhaltig weggefallen sind.“

## Lesarten

* **§ 8, Monate.** „mindestens einem Jahr“ rechnet das Modell in ganzen Monaten: zwölf Monate genügen, elf nicht.
* **§ 8, Form.** Der Nachweis ist „durch eine Kreditrahmenbestätigung“ zu erbringen. Eine andere Form steht der Anforderung
  entgegen (Eingabe `form`); das Modell nimmt keinen Ersatznachweis an.
* **§ 19 Abs 1, Zeitpunkt.** „zwischen 00:00 und 06:00 Uhr“ liest das Modell als Zeitraum bis 06:00 Uhr, ohne 06:00 Uhr selbst:
  um 05:59 besteht die Pflicht, um 06:00 nicht mehr. Die Zeit wird in Minuten seit Mitternacht eingegeben.
* **§ 19 Abs 1 Satz 2, Ergänzung oder Ersatz.** Satz 2 kann die Nachtschließung ergänzen oder für Wettannahmestellen im
  Gastgewerbebetrieb ersetzen. Das Modell entscheidet das nicht: Im Gastgewerbebetrieb (oder wenn das offen ist) ist die Pflicht
  zu jeder Uhrzeit `offen`; die Betriebszeiten des Gastgewerbes kennt es nicht. Außerhalb eines Gastgewerbebetriebs gilt Satz 1.
* **§ 19 Abs 2, „Abweichung“.** Gemeint ist der Unterschied zur Zeitzone Österreichs. Das Modell nimmt die Differenz in
  Minuten als Eingabe; „mehr als 3 Stunden“ heißt mehr als 180 Minuten. Die 30 Minuten vor und nach der
  Veranstaltung sind Obergrenzen („bis zu“), die Gastgewerbe-Schranke („keinesfalls überschritten“) ist eine Eingabe.
* **§ 21 Abs 4, Ablauf von sechs Monaten.** Ob die Aufhebung schon an dem Tag, der sechs Monate nach dem Beginn der Sperre
  liegt, oder erst am Folgetag möglich ist, bleibt `offen`.
* **§ 21 Abs 4 als notwendige Bedingung.** Die Zustimmung und das Wegfallen der Gründe sind Eingaben; `ja` heißt nur, dass die
  Bedingungen für die Aufhebung erfüllt sind. Ob der Wettunternehmer aufhebt, bleibt seine Entscheidung.

## Geltungsbeginn

Die Grenzen des § 8 und des § 19 gelten seit 1. Juni 2017 (LSB40019367, LSB40019378). Für § 21 gilt die Fassung seit
1. Mai 2023 (LSB40027229). Eine Sperre, die vor diesem Tag begann, hat das Modell nicht geprüft; das Modell gibt dafür
`offen` aus (`sperreAufhebbar`).

## Befunde

* **Ein Buchmacher mit 299 999 Euro Kreditrahmen erfüllt § 8 Z 1 nicht.** Der Betrag ist eine Untergrenze, keine Schätzung.
* **Außerhalb eines Gastgewerbebetriebs muss eine Wettannahmestelle um 05:59 Uhr geschlossen sein, um 06:00 Uhr nicht**
  (§ 19 Abs 1). Bei sportlichen Großereignissen gilt die Ausnahme des § 19 Abs 2; im Gastgewerbebetrieb ist es offen.
* **Vor Ablauf von sechs Monaten gibt das Modell für die Aufhebung einer Fremdsperre `nein` aus** (§ 21 Abs 4), auch wenn
  Landesregierung und Gründe bereits feststehen. Die Beispiele zeigen je einen Tag davor und danach; einen Allsatz über alle
  Daten gibt es nicht.

## Rechtsprechung

* VwGH, Ra 2024/02/0240, ECLI:AT:VWGH:2025:RA2024020240.L04 (27. November 2025, § 34 Abs 1 Z 9 und Z 12): zwei verschiedene
  Übertretungen, die andere Verhaltensweisen bestrafen (siehe `Strafen.lean`).
* Suche im Zwischenspeicher (Stand 29. Dezember 2026, `judikatur "WettunternehmerG Slbg 2017" --gericht Vwgh`, 5 Treffer): keine
  Entscheidung zu § 8, § 19 oder § 21 Abs 4. Die Treffer betreffen § 18 und § 34 (siehe `Strafen.lean`).

## Nicht modelliert

* § 1 bis § 7 (Ziele, Begriffe, persönliche Voraussetzungen, Zuverlässigkeit der Bewilligungswerber): nicht modelliert; die
  Voraussetzungen sind in dieser Datei nicht als Eingaben geführt.
* § 5 Abs 1 und 2, § 6 (Bewilligungsvoraussetzungen Buchmacher, Totalisateur, Wettvermittler, einschließlich der
  Staatsbürgerschaft und des BQ-AnerG): nicht modelliert.
* § 9 bis § 11 (Wettreglement, fachliche Befähigung, Befristung 2 und 5 Jahre nach § 11 Abs 1, Antrag): nicht modelliert.
* § 12 bis § 14 (Ruhen, Erlöschen, Entziehung der Bewilligung): nicht modelliert.
* § 16 bis § 18 (Wettbuch, Wettscheine, Kennzeichnung, Ausübungsvorschriften in der Wettannahmestelle): nicht modelliert.
* § 20 (Wettterminals, Wettkundenkarte) und § 21 Abs 1 bis 3, 5 bis 8 (Ausschluss, Selbstsperre, Dokumentation): nicht modelliert.
* § 22 bis § 24o (Anzeigen, Geldwäsche- und Terrorismusfinanzierungs-Pflichten): eigenes späteres Vorhaben, für das
  umfangreiche Verweise auf das Bundesrecht nötig sind.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8, 19 Abs 1 und 2, 21 Abs 4 S.WuG | `slbg_kredit_elf_monate_nein`, `slbg_sperre_sechs_monate`

namespace AustrianLawLean.SlbgWettUG

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen

/-! ## § 8: Nachweis der wirtschaftlichen Leistungsfähigkeit -/

/-- Tätigkeit nach § 8 Z 1 (Buchmacher) und Z 2 (Totalisateur oder Wettvermittler). -/
inductive Taetigkeit where
  | buchmacher
  | totalisateurOderVermittler
  deriving DecidableEq, Repr

/-- Mindestbetrag der Kreditrahmenbestätigung in Euro (§ 8 Z 1 und Z 2). -/
def mindestbetragEuro : Taetigkeit → Nat
  | .buchmacher => 300000
  | .totalisateurOderVermittler => 100000

/-- Mindestgültigkeit der Kreditrahmenbestätigung in Monaten („mindestens einem Jahr“, § 8). -/
def mindestgueltigkeitMonate : Nat := 12

/-- Erfüllt der Nachweis die Anforderungen des § 8? Die Bedingungen sind alle notwendig. Der Betrag und die Gültigkeit
stehen zuerst, damit ein sicher zu geringer Betrag die Antwort `nein` bestimmt, auch wenn der Geldinstitut-Ort offen ist. -/
def kreditNachweisGenuegt (taetigkeit : Taetigkeit) (betragEuro gueltigMonate : Nat)
    (form institutInEU : Wertung) : Wertung :=
  let betragOk : Wertung := if mindestbetragEuro taetigkeit ≤ betragEuro then .ja else .nein
  let gueltigOk : Wertung := if mindestgueltigkeitMonate ≤ gueltigMonate then .ja else .nein
  Wertung.und betragOk (Wertung.und gueltigOk (Wertung.und form institutInEU))

/-- Ein Buchmacher-Nachweis von 299 999 Euro genügt nicht, 300 000 Euro genügen. -/
theorem slbg_kredit_buchmacher_grenze :
    kreditNachweisGenuegt .buchmacher 299999 12 .ja .ja = .nein ∧
    kreditNachweisGenuegt .buchmacher 300000 12 .ja .ja = .ja := by
  decide

/-- Elf Monate Gültigkeit genügen nicht, zwölf Monate schon; bei zu geringer Gültigkeit ist die Antwort `nein`, auch wenn
die Form und der Sitz des Geldinstituts offen sind. -/
theorem slbg_kredit_elf_monate_nein :
    kreditNachweisGenuegt .totalisateurOderVermittler 100000 11 .offen .offen = .nein ∧
    kreditNachweisGenuegt .totalisateurOderVermittler 100000 12 .ja .ja = .ja := by
  decide

/-- Beispiel: Wettvermittler mit 100 000 Euro, zwölf Monaten, Form erfüllt, Geldinstitut im EU-Raum offen: offen. -/
example : kreditNachweisGenuegt .totalisateurOderVermittler 100000 12 .ja .offen = .offen := by
  decide

/-! ## § 19: Betriebszeiten der Wettannahmestelle -/

/-- Ende der Schließzeit in Minuten seit Mitternacht (00:00 bis 06:00 Uhr, § 19 Abs 1; 06:00 Uhr nicht erfasst, Lesart). -/
def schliesszeitEnde : Nat := 360

/-- Muss die Wettannahmestelle zu einer Uhrzeit geschlossen sein (§ 19 Abs 1)? Außerhalb eines Gastgewerbebetriebs
(`gastgewerbe = .nein`) zwischen 00:00 und 06:00 Uhr ja, sonst nein. Im Gastgewerbebetrieb oder wenn das offen ist: `offen`
(Satz 2, siehe Lesarten). -/
def schliessungPflicht (minutenSeitMitternacht : Nat) (gastgewerbe : Wertung) : Wertung :=
  match gastgewerbe with
  | .nein => if minutenSeitMitternacht < schliesszeitEnde then .ja else .nein
  | _ => .offen

/-- Um 05:59 Uhr besteht die Schließpflicht, um 06:00 Uhr nicht (außerhalb eines Gastgewerbebetriebs). -/
theorem slbg_schliess_grenze :
    schliessungPflicht 359 .nein = .ja ∧ schliessungPflicht 360 .nein = .nein := by
  decide

/-- Im Gastgewerbebetrieb ist auch um 05:30 Uhr nichts entschieden (ergänzende oder ersetzende Lesart des Satzes 2). -/
example : schliessungPflicht 330 .ja = .offen := by
  decide

/-- Die Zusatzzeit bei sportlichen Großereignissen in Minuten vor und nach der Veranstaltung (§ 19 Abs 2: „bis zu 30 Minuten“). -/
def grossereignisZusatzMinuten : Nat := 30

/-- Darf die Wettannahmestelle bei einem Großereignis außerhalb der Betriebszeiten geöffnet sein (§ 19 Abs 2)? Die Befugnis
setzt ein sportliches Großereignis (Eingabe) in einer Zeitzone voraus, die mehr als drei Stunden abweicht (sonst `nein`). Sie
reicht höchstens 30 Minuten vor und nach der Veranstaltung (sonst `nein`) und nie über die Gastgewerbe-Zeit hinaus
(`gastgewerbeZeitErlaubt`: ja, wenn kein Gastgewerbebetrieb ist oder dessen Zeit die Öffnung gestattet). Ein `ja` ist eine
Befugnis, keine Pflicht. -/
def grossereignisOeffnung (grossereignis gastgewerbeZeitErlaubt : Wertung) (zeitzonenDifferenzMinuten minutenVorher minutenNachher : Nat) :
    Wertung :=
  if zeitzonenDifferenzMinuten ≤ 180 then .nein
  else if grossereignisZusatzMinuten < minutenVorher ∨ grossereignisZusatzMinuten < minutenNachher then .nein
  else Wertung.und grossereignis gastgewerbeZeitErlaubt

/-- Bei genau drei Stunden Zeitunterschied gilt die Befugnis nicht, bei dreieinhalb Stunden schon, und nur innerhalb von 30 Minuten. -/
theorem slbg_grossereignis_drei_und_vier_stunden :
    grossereignisOeffnung .ja .ja 180 30 30 = .nein ∧ grossereignisOeffnung .ja .ja 210 30 30 = .ja ∧
    grossereignisOeffnung .ja .ja 240 31 0 = .nein := by
  decide

/-! ## § 21 Abs 4: Aufhebung der Fremdsperre -/

/-- Fassung des § 21 seit 1. Mai 2023 (LSB40027229). Sperren davor sind nicht Wortlaut-geprüft. -/
def fassung21Beginn : Datum := ⟨2023, 5, 1⟩

/-- Frühestens nach sechs Monaten darf die Sperre aufgehoben werden (§ 21 Abs 4). -/
def sperreFrueheste (beginn : Datum) : Datum := Datum.plusMonate beginn 6

/-- Darf der Wettunternehmer die Fremdsperre aufheben? Sperren vor der geltenden Fassung: `offen`. Vor Ablauf von sechs
Monaten: `nein`. Am Tag sechs Monate nach dem Beginn höchstens `offen`. Danach muss die Zustimmung der Landesregierung vorliegen und die Gründe müssen weggefallen sein
(`ja` heißt nur: die Bedingungen sind erfüllt). Die Zustimmung ist ausdrücklich oder fiktiv: nach § 21 Abs 8 gilt sie als
erteilt, wenn die Landesregierung nicht innerhalb von zwei Monaten ab Einlangen der Mitteilung untersagt. Eine Eingabe `nein`
meint, dass die Zustimmung am Stichtag sicher nicht vorliegt (Untersagung oder die zwei Monate laufen noch); das bloße
Ausbleiben einer Antwort nach zwei Monaten ist `ja`. -/
def sperreAufhebbar (beginn stichtag : Datum) (zustimmung gruendeWeggefallen : Wertung) : Wertung :=
  if Datum.lt beginn fassung21Beginn then .offen
  else if Datum.lt stichtag (sperreFrueheste beginn) then .nein
  else if Datum.le stichtag (sperreFrueheste beginn) then Wertung.und .offen (Wertung.und zustimmung gruendeWeggefallen)
  else Wertung.und zustimmung gruendeWeggefallen

/-- Eine Sperre vom 1. Juli 2024: Am 31. Dezember 2024 darf sie nicht aufgehoben werden, am 1. Jänner 2025 ist es offen, am
2. Jänner 2025 sind die sechs Monate abgelaufen. -/
theorem slbg_sperre_sechs_monate :
    sperreAufhebbar ⟨2024, 7, 1⟩ ⟨2024, 12, 31⟩ .ja .ja = .nein ∧
    sperreAufhebbar ⟨2024, 7, 1⟩ ⟨2025, 1, 1⟩ .ja .ja = .offen ∧
    sperreAufhebbar ⟨2024, 7, 1⟩ ⟨2025, 1, 2⟩ .ja .ja = .ja := by
  decide

/-- Eine Sperre vor dem 1. Mai 2023 ist nicht geprüft: `offen`, auch bei vollständigen Eingaben. -/
example : sperreAufhebbar ⟨2023, 4, 30⟩ ⟨2025, 1, 1⟩ .ja .ja = .offen := by
  decide

/-- Eine Sperre nach dem 1. Mai 2023 ohne Zustimmung der Landesregierung: nein, wenn die Zustimmung sicher fehlt. -/
example : sperreAufhebbar ⟨2024, 7, 1⟩ ⟨2025, 1, 2⟩ .nein .ja = .nein := by
  decide

end AustrianLawLean.SlbgWettUG
