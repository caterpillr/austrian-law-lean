import AustrianLawLean.BStMG.Vignette
import AustrianLawLean.BStMG.Mautprellerei
import AustrianLawLean.VStG.Verjaehrung
import AustrianLawLean.VStG.Strafverfahren

/-!
# Fall 6.14: Die abgelaufene Vignette

## Sachverhalt

Lena fährt einen Pkw mit einer technisch zulässigen Gesamtmasse von 1 800 kg. Ihre digitale
Zweimonatsvignette (auf ihr Kennzeichen registriert) gilt ab dem 1. Oktober 2026. Am Donnerstag,
3. Dezember 2026 fährt sie auf der Westautobahn A 1 (kein Abschnitt, für den Ausnahmen gelten) in
Richtung Wien. Eine Kamera der Autobahnen- und Schnellstraßen-Finanzierungs-Aktiengesellschaft
(ASFINAG) erfasst das Kennzeichen. Am Donnerstag, 10. Dezember 2026 fertigt die ASFINAG eine schriftliche
Aufforderung zur Zahlung der Ersatzmaut an Lena als Zulassungsbesitzerin aus (die Mautordnung setzt die
Ersatzmaut mit 120 Euro fest; dieser Betrag ist angenommen, die Mautordnung wurde nicht im RIS
abgefragt). Lena schiebt die Sache auf; die Gutschrift auf dem Konto der ASFINAG erfolgt erst am Freitag,
8. Jänner 2027. Die Behörde erlässt am 20. Jänner 2027 eine Strafverfügung über 300 Euro.

Fuhr Lena ohne gültige Vignette? Ist sie wegen der Ersatzmaut straflos, und wie wäre es bei einer Zahlung
einen Tag früher? Ist die Strafverfügung zulässig und die Tat nicht verjährt? Und wie wäre es, wenn Lenas
Sohn das Auto gefahren hätte, oder wenn sie die Aufforderung nie wirksam erhalten hätte?

## Was der Fall zeigt

Vier Module greifen ineinander: Mautart und Vignette (BStMG §§ 6, 10, 11), Mautprellerei und Ersatzmaut
(BStMG §§ 19, 20, 23), Strafverfügung (VStG § 47) und Verjährung (VStG § 31).

* **Abgelaufen am 1. Dezember:** Die Zweimonatsvignette ab 1. Oktober gilt bis Ablauf des 1. Dezember
  2026; am 3. Dezember fährt Lena ohne gültige Vignette. Für einen Pkw ist die zeitabhängige Maut
  geschuldet, die Tat ist Mautprellerei nach § 20 Abs 1 BStMG mit Strafrahmen 300 bis 3 000 Euro
  (`lena_ohne_vignette`).
* **Ein Tag entscheidet:** Die Ersatzmaut (120 Euro, unter der Mindeststrafe von 300 Euro) muss binnen vier
  Wochen ab Ausfertigung gutgeschrieben werden, also bis Donnerstag 7. Jänner 2027. Die Gutschrift am
  8. Jänner kommt einen Tag zu spät: die Tat bleibt strafbar; am 7. Jänner wäre sie straflos gewesen
  (`lena_ersatzmaut`).
* **Strafverfahren:** Die Mindeststrafe von 300 Euro lässt eine Strafverfügung (bis 600 Euro) zu, eine
  Organstrafverfügung nicht; die Strafverfügung am 20. Jänner 2027 ist eine rechtzeitige
  Verfolgungshandlung (Jahresfrist bis 3. Dezember 2027), das Straferkenntnis darf bis 3. Dezember 2029
  ergehen; nach einem Einspruch wird die Strafe nicht höher. Eine Ermahnung kommt nach dem VwGH bei der
  Mautprellerei nicht in Frage (`lena_strafverfahren`).
* **Der Sohn als Lenker:** Die Zulassungsbesitzerin haftet für die Geldstrafe des Lenkers nur bei der
  fahrleistungsabhängigen Maut (§ 23 Abs 1 BStMG), bei der Vignette nicht (`variante_sohn`).
* **Nie wirksam aufgefordert:** Ist die Aufforderung nicht wirksam zugestellt, läuft keine Frist, und
  Lena kann die Ersatzmaut noch im Strafverfahren zahlen (VwGH Ra 2019/06/0174, `variante_unwirksam`).
* **Prüfung zum 1. Jänner 2027:** Die Abfrage der §§ 11, 12, 19 und 20 BStMG mit Datum 1. Jänner 2027
  liefert dieselben Fassungen, an der Rechtslage ändert sich also zum Jahreswechsel nichts. Die
  Jahresvignette 2027 gilt schon ab 1. Dezember 2026 (`jahresvignette_haette_gereicht`).

## Verwendete Normen

RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
BStMG 2002 § 2 (`NOR40033297`), § 5 (`NOR40180763`), § 6 (`NOR40256514`), § 9 (`NOR40272737`), § 10
(`NOR40256520`), § 11 (`NOR40272738`), § 12 (`NOR40282979`), § 13 (`NOR40272740`), § 19
(`NOR40272742`), § 20 (`NOR40256531`), § 21 (`NOR40152055`), § 23 (`NOR40033318`), § 32
(`NOR40256533`); VStG §§ 31, 32, 47, 49, 49a, 50 (siehe `VStG/Verjaehrung.lean` und
`VStG/Strafverfahren.lean`).

## Nicht modelliert

* Die Mautordnung (Betrag der Ersatzmaut ist angenommen), der Beginn der Wirksamkeit einer digitalen
  Vignette nach dem Kauf, Feststellung des Lenkers (Lenkerauskunft, § 103 Abs 2 KFG), die automatische
  Überwachung samt Datenschutz (§ 19a BStMG).
* Zustellung der Strafverfügung, Fristverschiebung bei der Zahlungsfrist (Tag bis einschließlich 7. Jänner
  2027 angenommen), Strafbemessung im Rahmen, Kosten (§ 64 VStG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 6.14: Die abgelaufene Vignette (BStMG, VStG) | `lena_ohne_vignette`, `lena_ersatzmaut`, `lena_strafverfahren`, `variante_sohn`, `variante_unwirksam`

namespace AustrianLawLean.Faelle.Vignette

open AVG.Fristen BStMG VStG

/-- Lenas Pkw: mehrspurig, 1 800 kg. -/
def pkw : Vignette.Kfz := { spur := .mehrspurig, gesamtmasseKg := 1800 }

/-- Lenas Zweimonatsvignette ab 1. Oktober 2026. -/
def zweimonats : Vignette.Vignette := { typ := .zweimonats, erster := ⟨2026, 10, 1⟩ }

/-- Der Tag der Fahrt: Donnerstag, 3. Dezember 2026. -/
def fahrt : Tag := tagNr 2026 12 3

/-- Teil 1: Der Pkw unterliegt der zeitabhängigen Maut; auf der A 1 (vignettenpflichtig) ist die Vignette
    zu entrichten. Die Zweimonatsvignette gilt bis Ablauf des 1. Dezember, am 3. Dezember also nicht mehr:
    Mautprellerei nach § 20 Abs 1 mit 300 bis 3 000 Euro; Ermahnung nicht möglich (VwGH). -/
theorem lena_ohne_vignette :
    Vignette.mautart pkw = .zeitabhaengig ∧
    Vignette.entrichtung pkw .vignettenpflichtig = .vignette ∧
    zweimonats.letzterTag = tagNr 2026 12 1 ∧
    zweimonats.gueltigAm fahrt = false ∧
    Mautprellerei.tatbestand .vignette = some .abs1 ∧
    Mautprellerei.strafrahmenEuro .abs1 = (300, 3000) ∧
    Mautprellerei.ermahnungMoeglich .abs1 = some false := by
  decide

/-- Die Mautordnung (angenommen): Ersatzmaut 120 Euro, unter der Höchstgrenze von 270 Euro. -/
def mautordnung : Mautprellerei.Mautordnung := ⟨12000, by decide⟩

/-- Der Tag der Ausfertigung der Aufforderung: Donnerstag, 10. Dezember 2026. -/
def ausfertigung : Tag := tagNr 2026 12 10

/-- Lenas Sachverhalt ohne Zahlung. -/
def ohneZahlung : Mautprellerei.Sachverhalt :=
  { entrichtet := false, aufforderung := some (.schriftlichAnZulassungsbesitzer, ausfertigung) }

/-- Teil 2: Vier Wochen ab Ausfertigung enden am 7. Jänner 2027. Bis dahin läuft die Frist; Gutschrift am
    7. Jänner: straflos; am 8. Jänner: zu spät, strafbar (und nach Fristende ohne Zahlung ebenso). Die
    Ersatzmaut ist niedriger als die Mindeststrafe von 300 Euro. -/
theorem lena_ersatzmaut :
    ausfertigung + 28 = tagNr 2027 1 7 ∧
    Mautprellerei.beurteilung ohneZahlung (tagNr 2026 12 20) = .fristLaeuft (tagNr 2027 1 7) ∧
    Mautprellerei.beurteilung { ohneZahlung with zahlung := some (tagNr 2027 1 7) } (tagNr 2027 1 20)
      = .straflosDurchErsatzmaut ∧
    Mautprellerei.beurteilung { ohneZahlung with zahlung := some (tagNr 2027 1 8) } (tagNr 2027 1 20)
      = .strafbar ∧
    Mautprellerei.beurteilung ohneZahlung (tagNr 2027 1 8) = .strafbar ∧
    mautordnung.ersatzmautCent < (Mautprellerei.strafrahmenEuro .abs1).1 * 100 := by
  decide

/-- Die Tat: Fahrt am 3. Dezember 2026. -/
def tat : Verjaehrung.Tat := { abgeschlossen := ⟨2026, 12, 3⟩ }

/-- Teil 3: 300 Euro (Mindeststrafe) liegen im Strafrahmen; die Strafverfügung ist bei Feststellung durch
    bildverarbeitende Überwachung möglich, die Organstrafverfügung (höchstens 90 Euro) nicht. Die
    Strafverfügung am 20. Jänner 2027 ist eine rechtzeitige Verfolgungshandlung; ein Straferkenntnis am
    15. April 2027 ist nicht verjährt, die Strafbarkeitsverjährung endet am 3. Dezember 2029. Nach einem
    Einspruch bleibt die Strafe bei höchstens 300 Euro, auch wenn die Behörde 500 für angemessen hielte. -/
theorem lena_strafverfahren :
    Strafverfahren.imStrafrahmen (Mautprellerei.strafrahmenEuro .abs1).1
      (Mautprellerei.strafrahmenEuro .abs1).2 300 = true ∧
    Strafverfahren.strafverfuegungMoeglich .bildverarbeitendeUeberwachung 300 = true ∧
    Strafverfahren.organstrafverfuegungMoeglich .bildverarbeitendeUeberwachung true true 300 = false ∧
    Verjaehrung.verfolgungsfristEnde none tat = tagNr 2027 12 3 ∧
    Verjaehrung.pruefe none tat 0 [tagNr 2027 1 20] (tagNr 2027 4 15) = .nichtVerjaehrt ∧
    Verjaehrung.strafbarkeitsfristEnde tat 0 = tagNr 2029 12 3 ∧
    Strafverfahren.strafeNachEinspruch 300 500 = 300 := by
  decide

/-- Variante: Lenas Sohn fährt mit ihrem Auto (von ihr überlassen). Gegen den Sohn als Lenker wird bestraft;
    Lena haftet als Zulassungsbesitzerin für Strafe und Verfahrenskosten nicht, weil § 23 Abs 1 nur die
    Übertretung des § 20 Abs 2 erfasst. Bei einem überlassenen Lkw über 3,5 Tonnen wäre es anders. -/
theorem variante_sohn :
    Mautprellerei.zulassungsbesitzerHaftet .abs1 true = false ∧
    Vignette.mautart { spur := .mehrspurig, gesamtmasseKg := 18000 } = .fahrleistungsabhaengig ∧
    Mautprellerei.zulassungsbesitzerHaftet .abs2 true = true := by
  decide

/-- Variante: Verfahren am 1. Februar 2027 beendet, Gutschrift erst am 15. März 2027. -/
def unwirksamNachVerfahren : Mautprellerei.Sachverhalt :=
  { ohneZahlung with wirksam := false, verfahrensende := some (tagNr 2027 2 1),
                     zahlung := some (tagNr 2027 3 15) }

/-- Variante: Die Aufforderung wurde nie wirksam zugestellt (Lena ist ins Ausland gezogen). Es läuft keine
    Frist; solange das Strafverfahren läuft, kann sie die Ersatzmaut noch zahlen (Gutschrift im März
    2027) und ist dann straflos; ist das Verfahren bereits beendet, nicht mehr. -/
theorem variante_unwirksam :
    Mautprellerei.beurteilung { ohneZahlung with wirksam := false } (tagNr 2027 3 1)
      = .nochZahlbarImVerfahren ∧
    Mautprellerei.beurteilung { ohneZahlung with wirksam := false, zahlung := some (tagNr 2027 3 15) }
      (tagNr 2027 3 20) = .straflosDurchErsatzmaut ∧
    Mautprellerei.beurteilung unwirksamNachVerfahren (tagNr 2027 3 20) = .strafbar := by
  decide

/-- Variante: Eine Jahresvignette 2027 (gilt ab 1. Dezember 2026) hätte am 3. Dezember 2026 gereicht, die
    Jahresvignette 2026 (bis 31. Jänner 2027) auch; beide Preise (Vignettenpreisverordnung 2025:
    106,80 Euro, für Vignetten ab 1. Dezember 2025) liegen unter der Mindeststrafe von 300 Euro. -/
theorem jahresvignette_haette_gereicht :
    (Vignette.jahresvignette 2027).gueltigAm fahrt = true ∧
    (Vignette.jahresvignette 2026).gueltigAm fahrt = true ∧
    Vignette.preis Vignette.preise2025 .mehrspurig .jahres < (Mautprellerei.strafrahmenEuro .abs1).1 * 100 := by
  decide

end AustrianLawLean.Faelle.Vignette
