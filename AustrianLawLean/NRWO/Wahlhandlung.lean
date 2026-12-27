import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Nationalratswahl: Wahlzeit, Wahllokal, Wahlzeugen und Stimmabgabe (§§ 52 bis 73 NRWO 1992)

Fassung: RIS, geltende Fassungen am 27. Dezember 2026 (Nationalrats-Wahlordnung 1992, Gesetzesnummer `10001199`): § 52
(`NOR40250839`; § 52 Abs 6 und 7 ab 1. Jänner 2028: `NOR40250853`, § 129 Abs 15), § 53 (`NOR12013950`), § 57 (`NOR40250842`), § 58 (`NOR40021151`), § 61 (`NOR40271265`), § 62
(`NOR40250845`), § 63 (`NOR40152577`), § 65 (`NOR40250847`), § 66 (`NOR40250848`), § 67 (`NOR40088050`), § 68
(`NOR40256583`), § 70 (`NOR40250851`), § 71 (`NOR40250852`), § 72 (`NOR40250854`), § 73 (`NOR40250855`). Quelle aller Zitate:
Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 52 Abs 2 NRWO 1992: „Das Ende der Wahlzeit darf nicht später als auf 17.00 Uhr festgelegt werden. Die Wahlsprengel,
Wahllokale, Verbotszonen und die Wahlzeit sind spätestens am achtundzwanzigsten Tag nach dem Stichtag festzusetzen.“

§ 53 Abs 3 NRWO 1992: „(3) Die Bildung von Wahlsprengeln mit weniger als 30 Wählern bedarf der Zustimmung der
Landeswahlbehörde, die nur gewährt werden darf, wenn das Wahlgeheimnis gewährleistet ist.“

§ 57 Abs 1 NRWO 1992: „Bei Wahlsprengeln von mehr als 500 Wahlberechtigten sind in Wahllokale mindestens zwei Wahlzellen
aufzustellen.“

§ 58 Abs 1 NRWO 1992: „(1) Im Gebäude des Wahllokals und in einem von der Gemeindewahlbehörde, in Wien vom Magistrat, zu
bestimmenden Umkreis (Verbotszone) ist am Wahltag jede Art der Wahlwerbung, insbesondere auch durch Ansprachen an die
Wähler, durch Anschlag oder Verteilen von Wahlaufrufen oder von Kandidatenlisten, ferner jede Ansammlung sowie das Tragen
von Waffen jeder Art verboten.“

§ 61 Abs 1 NRWO 1992: „(1) Zu jeder örtlichen Wahlbehörde und in jede besondere Wahlbehörde können von jeder Partei, deren
Landeswahlvorschlag veröffentlicht wurde, zwei wahlberechtigte Wahlzeugen entsendet werden. Die Wahlzeugen sind der
Bezirkswahlbehörde spätestens am zehnten Tag vor dem Wahltag durch den zustellungsbevollmächtigten Vertreter der Partei oder
einer von diesem bevollmächtigten Person schriftlich namhaft zu machen. Der Austausch eines Wahlzeugen durch die für die
Namhaftmachung befugten Personen ist bis zum dritten Tag vor dem Wahltag zulässig.“

§ 66 Abs 1 NRWO 1992: „Wähler mit Körperbehinderungen, Sinnesbehinderungen oder kognitiven Behinderungen dürfen sich von
einer Person, die sie selbst auswählen können und gegenüber dem Wahlleiter bestätigen müssen, führen und sich bei der
Wahlhandlung helfen lassen.“

§ 67 Abs 3 NRWO 1992: „(3) Besitzt der Wähler eine Urkunde oder Bescheinigung der in Abs. 2 bezeichneten Art nicht, so ist
er dennoch zur Abstimmung zuzulassen, wenn er der Mehrheit der Mitglieder der Wahlbehörde persönlich bekannt ist und kein
Einspruch gemäß § 71 Abs. 1 erhoben wird.“

§ 71 Abs 1 NRWO 1992: „Gegen die Zulassung der Stimmabgabe aus diesem Grund kann von den Mitgliedern der Wahlbehörde, den
Vertrauenspersonen und den Wahlzeugen sowie von den allenfalls im Wahllokal anwesenden Wählern nur so lange Einspruch erhoben
werden, als die Person, deren Wahlberechtigung angefochten wird, ihre Stimme nicht abgegeben hat.“

§ 72 Abs 2 NRWO 1992: „Werden Wahlsprengel gemäß Abs. 1 errichtet, so haben mobile Personen mit Behandlungsbedarf oder
Pflegebedarf ihr Wahlrecht in den Wahllokalen der nach Abs. 1 zuständigen Sprengelwahlbehörden auszuüben.“ Abs 3 Satz 1:
Die Sprengelwahlbehörde „kann sich mit ihren Hilfskräften, den Vertrauenspersonen und den Wahlzeugen zum Zweck der
Entgegennahme der Stimmen von Personen mit Behandlungsbedarf oder Pflegebedarf, die in ihrer Mobilität eingeschränkt sind,
auch in deren Liegeräume begeben.“

§ 73 Abs 1 NRWO 1992: „haben die Gemeindewahlbehörden, in Wien der Magistrat, spätestens am einundzwanzigsten Tag vor dem
Wahltag besondere Wahlbehörden einzurichten“.

## Geltungsbeginn

Die §§ 52, 61, 62, 65, 66, 68, 70, 71, 72 und 73 wurden mit dem Wahlrechtsänderungsgesetz 2023 geändert (§ 129 Abs 14, ab
1. Jänner 2024). Die Funktionen mit `wahltag` oder `stichtag` geben für die Zeit davor `none`; die übrigen (§§ 53, 58,
67) sind Rechenschritte der heutigen Fassung. § 52 Abs 6 gilt ab 1. Jänner 2028 in neuer Fassung; `barrierefreiheit`
unterscheidet das.
§ 61 ist in der Fassung ab 1. September 2025 wiedergegeben; was davor galt, ist nicht verglichen.

## Lesarten

* ‚spätestens am … Tag nach dem Stichtag‘ bzw. ‚vor dem Wahltag‘ zählt Tageszahlen; § 123 Abs 1 verschiebt kein Ende.
* Die Wahlzeit wird in Minuten seit Mitternacht eingegeben; 17.00 Uhr ist noch zulässig.
* § 57 Abs 1: die Mindestzahl von zwei Zellen gilt „bei Wahlsprengeln von mehr als 500 Wahlberechtigten“; sonst eine.
* § 67 Abs 3 ist eine zusätzliche Zulassung für Wähler, die keine Urkunde „besitzen“; sie setzt Mehrheit und fehlenden
  Einspruch voraus. Hat jemand den Ausweis nur nicht dabei, regelt das der Text nicht ausdrücklich: offen. Ergibt sich die
  Identität aus der vorgelegten Urkunde nicht einwandfrei, entscheidet die Wahlbehörde (§ 71 Abs 1 und 2): offen.
* § 72 Abs 3: Die Behörde „kann“ sich in den Liegeraum begeben; einen Anspruch darauf gibt das Modell nicht her. Rechnet es
  den Besuch, muss die Person unbeobachtet ausfüllen können (Satz 2); nach § 73 Abs 2 Satz 1 ebenso vor der besonderen
  Wahlbehörde.
* § 52 Abs 8 nennt die „gemäß Abs. 6“ übermittelten Daten; die Übermittlung steht in Abs 7. Gerechnet ist nur die Frist.
* § 68 Abs 1 gibt „jeden Wahlkartenwähler“ ohne Stimmzettel einen Ersatz, § 70 Abs 2 verlangt vor der Behörde der
  ursprünglichen Eintragung den schon ausgefolgten: Ohne ihn ist `abgabeEigeneBehoerde` offen.
* § 57 Abs 6: Für nicht barrierefreie Lokale sagt der Satz nichts (`none`).
* § 66 Abs 2: wer als behindert gilt, ist eine Wertung (‚ohne fremde Hilfe nicht zugemutet‘).

## Rechtsprechung

Abgefragt am 27. Dezember 2026 beim VfGH (`NRWO §67`: 3 Treffer, `§71`: 2).

* VfGH WI-2/96, 28. Juni 1996, zur Nationalratswahl 1995: Eine Person darf auch ein Mitglied der Wahlbehörde als
  Geleitperson wählen (`hilfeZulaessig` schränkt die Wahl nicht auf bestimmte Personen ein):
  `ECLI:AT:VFGH:1996:WI2.1996`: »Im übrigen schließt es der Wortlaut des § 66 Abs 1 NRWO 1992 nicht aus, daß sich ein gebrechlicher Wähler ein Mitglied der Wahlbehörde, hier den Wahlleiter, als Geleitperson auswählt.«
  Die Stimmabgaben mit Hilfe, die entgegen § 66 Abs 3 nicht in der Niederschrift standen, waren eine Rechtswidrigkeit, ohne
  Auswirkung auf das Ergebnis.

## Befunde

* Wer keinen Ausweis besitzt, darf nur wählen, wenn die Mehrheit der Wahlbehörde ihn kennt und niemand Einspruch erhebt
  (`nrwo_ohne_ausweis`); nach Abgabe der Stimme ist ein Einspruch nicht mehr möglich (`nrwo_einspruch_nur_vorher`).
* Ein Wähler mit Wahlkarte braucht zusätzlich einen Ausweis (`wahlkarte_und_ausweis`), anders als der Wähler im
  Verzeichnis, für den die Bekanntheit nach § 67 Abs 3 genügen kann.

## Nicht modelliert

* Die Einrichtung der Wahllokale (§§ 54 bis 56), die Vermerke (§ 69) und die Wahl im Gefängnis und Ähnlichem (§ 74: nicht Teil dieses Pakets).
* Teile zugeordneter Absätze: die Verbotszonen der Nachbargemeinde (§ 52 Abs 4), die Weiterleitung an die
  Landeswahlbehörden (§ 52 Abs 7 Satz 1), Eintragung auf dem leeren Stimmzettel und Vernichten des Kuverts (§ 68 Abs 1),
  versiegelte Behältnisse, Stimmzettelprüfung und Niederschrift (§ 73 Abs 3).
* @nicht-modelliert 10001199/p52/abs1: ‚Jede Gemeinde ist Wahlort‘, eine Begriffsbestimmung ohne Tatbestand.
* @nicht-modelliert 10001199/p61/abs2: Rolle der Wahlzeugen: kein Einfluss auf die Wahlhandlung, keine Geheimhaltungspflicht.
* @nicht-modelliert 10001199/p62/abs2: Pflicht des Wahlleiters, für Ruhe und Ordnung zu sorgen.
* @nicht-modelliert 10001199/p62/abs4: Mitwirkung des öffentlichen Sicherheitsdienstes auf Ersuchen des Wahlleiters.
* @nicht-modelliert 10001199/p63/abs2: Die Behörde überzeugt sich, dass die Urne leer ist; keine genannte Rechtsfolge.
* @nicht-modelliert 10001199/p65/abs3: Einzeleinlass, soweit ‚erforderlich erscheint‘ (Ermessen des Wahlleiters).
* @nicht-modelliert 10001199/p66/abs5: reiner Verweis auf § 72 (dort gerechnet).
* @nicht-modelliert 10001199/p66/abs6: Information in leicht lesbarer Form herstellen und verbreiten.
* @nicht-modelliert 10001199/p52/abs2/satz1: Wer bestimmt, ob eine Gemeinde in Sprengel geteilt wird: Zuständigkeit.
* @nicht-modelliert 10001199/p52/abs2/satz2: Wer Sprengel, Lokale, Verbotszonen und Wahlzeit festsetzt: Zuständigkeit.
* @nicht-modelliert 10001199/p57/abs1/satz2: Mehrere Zellen „können“ aufgestellt werden (Ermessen).
* @nicht-modelliert 10001199/p61/abs1/satz4: Eintrittsschein des Wahlzeugen, ohne genannte Rechtsfolge.
* @nicht-modelliert 10001199/p66/abs3/satz1: Wer im Zweifel entscheidet; der Zweifel ist die Eingabe `offen`.
* @nicht-modelliert 10001199/p66/abs3/satz2: Niederschrift über die Stimmabgabe mit Hilfe.
* @nicht-modelliert 10001199/p67/abs3/satz2: Niederschrift über die Zulassung ohne Ausweis.
* @nicht-modelliert 10001199/p72/abs1/satz1: Die Gemeindewahlbehörde „kann“ Anstaltssprengel errichten; ob, ist Eingabe.
* @nicht-modelliert 10001199/p72/abs1/satz2: §§ 52 bis 54 sind sinngemäß zu beachten (Verweis).
* @nicht-modelliert 10001199/p72/abs4: §§ 39, 40, 68 und 70 sind zu beachten (Verweis).
* @nicht-modelliert 10001199/p73/abs1/satz2: Zusammensetzung der besonderen Wahlbehörde.
* @nicht-modelliert 10001199/p73/abs1/satz3: Beisein von Wahlzeugen und akkreditierten Personen bei der besonderen Behörde.
* @nicht-modelliert 10001199/p73/abs1/satz4: §§ 52 und 54 sind sinngemäß zu beachten (Verweis).
* Die Wahlwerbung außerhalb der Verbotszone und die Waffenverbote nach anderen Gesetzen.
* @nicht-modelliert 10001199/p53/abs1: Einteilung so, dass höchstens „etwa siebzig“ Wähler in der Stunde abgefertigt werden.
* @nicht-modelliert 10001199/p53/abs2: Einteilung in Streulagen (Ermessen).
* @nicht-modelliert 10001199/p63/abs1: Übergabe der Verzeichnisse und Stimmzettel an die Behörde.
* @nicht-modelliert 10001199/p65/abs2: Legitimation und Niederschrift der Wahlbeobachter.
* @nicht-modelliert 10001199/p68/abs4: Vermerk im Abstimmungsverzeichnis, ohne genannte Rechtsfolge.
* @nicht-modelliert 10001199/p68/abs5: Elektronisches Abstimmungsverzeichnis.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 52 bis 73 NRWO 1992: Wahlhandlung | `nrwo_ohne_ausweis`, `nrwo_einspruch_nur_vorher`, `wahlzeugen_fristen`, `heim_faelle`

namespace AustrianLawLean.NRWO.Wahlhandlung

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Inkrafttreten der Fassungen des Wahlrechtsänderungsgesetzes 2023: 1. Jänner 2024, als Tageszahl. -/
def inkrafttreten : Nat := AVG.Fristen.tagNr 2024 1 1

/-- Ein Wert der Fassung des Wahlrechtsänderungsgesetzes 2023: `none` für Wahltage davor. -/
def ab2024 {α : Type} (wahltag : Nat) (x : α) : Option α := if wahltag < inkrafttreten then none else some x

/-! ## Wahlzeit, Sprengel, Zellen (§§ 52, 53, 57) -/

/-- § 52 Abs 2: Das Ende der Wahlzeit (Minuten seit Mitternacht) darf nicht später als 17.00 Uhr sein. `none` vor 2024.
    @key 10001199/p52/abs2/satz3 -/
def wahlzeitEndeZulaessig (wahltag minuten : Nat) : Option Bool :=
  if wahltag < inkrafttreten then none else some (minuten ≤ 17 * 60)

/-- § 52 Abs 2: Sprengel, Lokale, Verbotszonen und Wahlzeit sind „spätestens am achtundzwanzigsten Tag nach dem
    Stichtag“ festzusetzen.
    @key 10001199/p52/abs2/satz4 -/
def festsetzungRechtzeitig (stichtag tag : Nat) : Option Bool :=
  if stichtag < inkrafttreten then none else some (tag ≤ stichtag + 28)

/-- § 53 Abs 3: Ein Sprengel mit weniger als 30 Wählern braucht die Zustimmung der Landeswahlbehörde, und die darf nur
    bei gewährleistetem Wahlgeheimnis erteilt werden.
    @key 10001199/p53/abs3 -/
def sprengelZulaessig (waehler : Nat) (zustimmung wahlgeheimnis : Bool) : Bool :=
  30 ≤ waehler || (zustimmung && wahlgeheimnis)

/-- § 57 Abs 1: Mindestzahl der Wahlzellen im Wahllokal.
    @key 10001199/p57/abs1/satz1
    @key 10001199/p57/abs1/satz3 -/
def wahlzellenMindestens (wahlberechtigte : Nat) : Nat := if 500 < wahlberechtigte then 2 else 1

/-- Alle Grenzen beidseitig. -/
theorem zeit_und_groesse_grenzen (w : Nat) (h : inkrafttreten ≤ w) :
    wahlzeitEndeZulaessig w (17 * 60) = some true ∧ wahlzeitEndeZulaessig w (17 * 60 + 1) = some false ∧
    festsetzungRechtzeitig w (w + 28) = some true ∧ festsetzungRechtzeitig w (w + 29) = some false ∧
    sprengelZulaessig 30 false false = true ∧ sprengelZulaessig 29 false true = false ∧
    sprengelZulaessig 29 true false = false ∧ sprengelZulaessig 29 true true = true ∧
    wahlzellenMindestens 500 = 1 ∧ wahlzellenMindestens 501 = 2 := by
  have h' : ¬ w < inkrafttreten := by omega
  refine ⟨?_, ?_, ?_, ?_, rfl, rfl, rfl, rfl, rfl, rfl⟩ <;> simp [wahlzeitEndeZulaessig, festsetzungRechtzeitig, h']

example : wahlzeitEndeZulaessig (AVG.Fristen.tagNr 2019 9 29) 1020 = none ∧
    wahlzeitEndeZulaessig (AVG.Fristen.tagNr 2024 9 29) 1020 = some true := by decide

/-! ## Verbotszone (§ 58) -/

/-- Was § 58 Abs 1 verbietet. -/
inductive Handlung where
  | wahlwerbung
  | ansammlung
  | waffeTragen
  deriving DecidableEq, Repr

/-- § 58 Abs 1 und 2: verboten am Wahltag im Gebäude des Wahllokals oder in der Verbotszone; das Waffenverbot gilt nicht für
    die Dienstwaffen von im Dienst befindlichen Organen des öffentlichen Sicherheitsdienstes und Justizwachebeamten, die sie
    nach ihren Vorschriften tragen müssen. `none`: außerhalb von Gebäude und Zone oder an einem anderen Tag regelt § 58
    nichts.
    @key 10001199/p58/abs1
    @key 10001199/p58/abs2 -/
def verboten (amWahltag imGebaeudeOderZone dienstwaffePflicht : Bool) (h : Handlung) : Option Bool :=
  if !amWahltag || !imGebaeudeOderZone then none
  else some (match h with
    | .waffeTragen => !dienstwaffePflicht
    | _ => true)

/-- Verbotszone: Werbung und Ansammlung sind auch für Sicherheitsorgane nicht ausgenommen; außerhalb regelt § 58 nichts. -/
theorem verbotszone_faelle :
    verboten true true true .waffeTragen = some false ∧ verboten true true false .waffeTragen = some true ∧
    verboten true true true .wahlwerbung = some true ∧ verboten true true false .ansammlung = some true ∧
    verboten false true false .wahlwerbung = none ∧ verboten true false false .wahlwerbung = none := by decide

/-- §§ 58 Abs 3, 62 Abs 3, 64 Abs 2, 66 Abs 4 und 77 Abs 2: Geldstrafe bis 218 Euro, Ersatzfreiheitsstrafe bis zwei Wochen.
    @key 10001199/p58/abs3
    @key 10001199/p62/abs3
    @key 10001199/p66/abs4 -/
def strafeImRahmen (cent ersatzTage : Nat) : Bool := cent ≤ 21800 && ersatzTage ≤ 14

example : strafeImRahmen 21800 14 = true ∧ strafeImRahmen 21801 14 = false ∧ strafeImRahmen 21800 15 = false := by
  decide

/-! ## Wahlzeugen und besondere Wahlbehörden (§§ 61, 73) -/

/-- § 61 Abs 1: höchstens zwei Wahlzeugen je Partei und Wahlbehörde, wahlberechtigt, nur für Parteien mit veröffentlichtem
    Landeswahlvorschlag; namhaft gemacht „spätestens am zehnten Tag vor dem Wahltag“ durch den Vertreter oder einen
    Bevollmächtigten, schriftlich. `none` vor 2024.
    @key 10001199/p61/abs1/satz1
    @key 10001199/p61/abs1/satz2 -/
def wahlzeugeZulaessig (wahltag tag : Nat) (lwvVeroeffentlicht wahlberechtigt befugtSchriftlich : Bool)
    (bereitsBenannt : Nat) : Option Bool :=
  if wahltag < inkrafttreten then none
  else some (lwvVeroeffentlicht && wahlberechtigt && befugtSchriftlich && bereitsBenannt < 2 && tag + 10 ≤ wahltag)

/-- § 61 Abs 1: Austausch eines Wahlzeugen „bis zum dritten Tag vor dem Wahltag“.
    @key 10001199/p61/abs1/satz3 -/
def austauschZulaessig (wahltag tag : Nat) (befugt : Bool) : Option Bool :=
  if wahltag < inkrafttreten then none else some (befugt && tag + 3 ≤ wahltag)

/-- § 73 Abs 1: Die besonderen Wahlbehörden sind „spätestens am einundzwanzigsten Tag vor dem Wahltag“ einzurichten.
    @key 10001199/p73/abs1/satz1 -/
def besondereBehoerdeRechtzeitig (wahltag tag : Nat) : Option Bool :=
  if wahltag < inkrafttreten then none else some (tag + 21 ≤ wahltag)

/-- Alle Fristen des § 61 und des § 73 beidseitig, und die Höchstzahl. -/
theorem wahlzeugen_fristen (w : Nat) (h : inkrafttreten ≤ w) (h21 : 22 ≤ w) :
    wahlzeugeZulaessig w (w - 10) true true true 1 = some true ∧
    wahlzeugeZulaessig w (w - 9) true true true 1 = some false ∧
    wahlzeugeZulaessig w (w - 10) true true true 2 = some false ∧
    wahlzeugeZulaessig w (w - 10) false true true 0 = some false ∧
    austauschZulaessig w (w - 3) true = some true ∧ austauschZulaessig w (w - 2) true = some false ∧
    besondereBehoerdeRechtzeitig w (w - 21) = some true ∧ besondereBehoerdeRechtzeitig w (w - 20) = some false := by
  have h' : ¬ w < inkrafttreten := by omega
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    simp [wahlzeugeZulaessig, austauschZulaessig, besondereBehoerdeRechtzeitig, h'] <;> omega

example : wahlzeugeZulaessig (AVG.Fristen.tagNr 2024 9 29) (AVG.Fristen.tagNr 2024 9 19) true true true 0 = some true ∧
    austauschZulaessig (AVG.Fristen.tagNr 2019 9 29) 0 true = none := by decide

/-! ## Zutritt, Hilfe, Identität (§§ 65, 66, 67, 70, 71) -/

/-- Wer in das Wahllokal darf (§ 65 Abs 1). -/
inductive Person where
  /-- Wahlbehörde, Hilfskräfte, Vertrauenspersonen, Wahlzeugen. -/
  | wahlbehoerdeOderZeuge
  /-- Wähler; `abgestimmt`: die Stimme ist abgegeben. -/
  | waehler (abgestimmt : Bool)
  /-- Erforderliche Begleitperson eines Wählers. -/
  | begleitperson
  /-- Wer verwendete Briefwahlkarten abgibt. -/
  | briefwahlkartenAbgabe
  /-- Ordnungsorgane, soweit erforderlich, und akkreditierte Wahlbeobachter. -/
  | ordnungOderAkkreditiert
  | sonstige
  deriving DecidableEq, Repr

/-- § 65 Abs 1: Zutritt zum Wahllokal. Ein Wähler hat es nach der Stimmabgabe „sofort zu verlassen“.
    @key 10001199/p65/abs1 -/
def zutritt (wahltag : Nat) (p : Person) : Option Bool :=
  if wahltag < inkrafttreten then none
  else some (match p with
    | .waehler abgestimmt => !abgestimmt
    | .sonstige => false
    | _ => true)

/-- § 66 Abs 1 und 3: Hilfe durch eine Begleitperson: nur bei Behinderung (`behindert`: die Ausfüllung ist ohne fremde Hilfe
    nicht zumutbar, § 66 Abs 2), mit selbst gewählter und dem Wahlleiter bestätigter Person. Wer nur als Vertreter,
    etwa Erwachsenenvertreter, handelt, ohne gewählt und bestätigt zu sein, darf nicht. `none` vor 2024.
    @key 10001199/p66/abs1
    @key 10001199/p66/abs2
    @key 10001199/p66/abs3/satz3 -/
def hilfeZulaessig (wahltag : Nat) (behindert : Wertung) (selbstGewaehlt bestaetigt : Bool) : Option Wertung :=
  if wahltag < inkrafttreten then none
  else some (if selbstGewaehlt && bestaetigt then behindert else .nein)

/-- Ohne eigene Wahl und Bestätigung nie, auch nicht für Vertreter. -/
theorem hilfe_nur_gewaehlt (w : Nat) (h : inkrafttreten ≤ w) (b : Wertung) (s : Bool) :
    hilfeZulaessig w b false s = some .nein ∧ hilfeZulaessig w b s false = some .nein := by
  have h' : ¬ w < inkrafttreten := by omega
  cases s <;> simp [hilfeZulaessig, h']

example : hilfeZulaessig (AVG.Fristen.tagNr 2024 9 29) .ja true true = some .ja ∧
    hilfeZulaessig (AVG.Fristen.tagNr 2024 9 29) .offen true true = some .offen ∧
    hilfeZulaessig (AVG.Fristen.tagNr 2019 9 29) .ja true true = none := by decide
example : zutritt (AVG.Fristen.tagNr 2024 9 29) (.waehler false) = some true ∧
    zutritt (AVG.Fristen.tagNr 2024 9 29) (.waehler true) = some false ∧
    zutritt (AVG.Fristen.tagNr 2024 9 29) .sonstige = some false ∧
    zutritt (AVG.Fristen.tagNr 2024 9 29) .begleitperson = some true := by decide

/-- Wie es um den Ausweis des Wählers steht. -/
inductive Ausweislage where
  /-- Er legt eine Urkunde oder amtliche Bescheinigung vor; `einwandfrei`: die Identität ist daraus einwandfrei ersichtlich
  (§ 67 Abs 1). -/
  | vorgelegt (einwandfrei : Wertung)
  /-- Er besitzt keine Urkunde oder Bescheinigung nach § 67 Abs 2. -/
  | besitztKeine
  /-- Er besitzt eine, hat sie aber nicht dabei. -/
  | nichtDabei
  deriving DecidableEq

/-- § 67 Abs 1 und 3, § 71: Zulassung zur Stimmabgabe nach der Identität. Vorausgesetzt ist, dass der Wähler Namen und
    Wohnadresse nennt und im Verzeichnis steht. Vorgelegter Ausweis, der die Identität einwandfrei zeigt, ohne Einspruch: ja.
    Zeigt er sie nicht einwandfrei oder wird Einspruch erhoben, entscheidet die Wahlbehörde: offen. Wer keinen besitzt, wird
    zugelassen, wenn die Mehrheit der Wahlbehörde ihn kennt und kein Einspruch erhoben wird. Wer ihn nur nicht dabei hat:
    offen (‚Lesarten‘ im Kopf).
    @key 10001199/p67/abs1
    @key 10001199/p67/abs3/satz1
    @key 10001199/p71/abs1/satz1
    @key 10001199/p71/abs2 -/
def identitaetZugelassen (lage : Ausweislage) (mehrheitBekannt einspruch : Bool) : Wertung :=
  match lage with
  | .vorgelegt einwandfrei => if einspruch then .offen else if einwandfrei == .ja then .ja else .offen
  | .besitztKeine => if mehrheitBekannt && !einspruch then .ja else .nein
  | .nichtDabei => .offen

/-- § 71 Abs 1: Ein Einspruch ist nur so lange möglich, als die Stimme nicht abgegeben ist. Nur diese zeitliche Grenze; ob
    Zweifel über die Identität bestehen und wer Einspruch erheben darf, prüft die Funktion nicht.
    @key 10001199/p71/abs1/satz2 -/
def einspruchFristOffen (wahltag : Nat) (stimmeAbgegeben : Bool) : Option Bool :=
  if wahltag < inkrafttreten then none else some (!stimmeAbgegeben)

/-- Ohne Ausweis nur mit Bekanntheit und ohne Einspruch; bei Zweifeln und Einspruch entscheidet die Behörde. -/
theorem nrwo_ohne_ausweis :
    identitaetZugelassen .besitztKeine true false = .ja ∧ identitaetZugelassen .besitztKeine true true = .nein ∧
    identitaetZugelassen .besitztKeine false false = .nein ∧ identitaetZugelassen .nichtDabei true false = .offen ∧
    identitaetZugelassen (.vorgelegt .ja) false false = .ja ∧ identitaetZugelassen (.vorgelegt .ja) false true = .offen ∧
    identitaetZugelassen (.vorgelegt .nein) true false = .offen := by decide

/-- Für jeden Wahltag ab 2024: Nach der Stimmabgabe gibt es keinen Einspruch mehr. -/
theorem nrwo_einspruch_nur_vorher (w : Nat) (h : inkrafttreten ≤ w) :
    einspruchFristOffen w false = some true ∧ einspruchFristOffen w true = some false := by
  have h' : ¬ w < inkrafttreten := by omega
  simp [einspruchFristOffen, h']

example : einspruchFristOffen (AVG.Fristen.tagNr 2019 9 29) false = none := by decide

/-- § 70 Abs 1: Wähler mit Wahlkarte brauchen die Wahlkarte und eine Urkunde, aus der sich „die Identität mit der in der
    Wahlkarte bezeichneten Person ergibt“ (`identisch`). `none` vor 2024.
    @key 10001199/p70/abs1 -/
def wahlkartenwaehlerZugelassen (wahltag : Nat) (wahlkarte ausweis : Bool) (identisch : Wertung) : Option Wertung :=
  ab2024 wahltag (if wahlkarte && ausweis then identisch else .nein)

/-- Anders als im Verzeichnis: ohne Ausweis nie mit Wahlkarte, auch wenn die Behörde die Person kennt. -/
theorem wahlkarte_und_ausweis (w : Nat) (h : inkrafttreten ≤ w) :
    wahlkartenwaehlerZugelassen w true false .ja = some .nein ∧ identitaetZugelassen .besitztKeine true false = .ja ∧
    wahlkartenwaehlerZugelassen w true true .offen = some .offen ∧
    wahlkartenwaehlerZugelassen w true true .ja = some .ja := by
  have h' : ¬ w < inkrafttreten := by omega
  simp [wahlkartenwaehlerZugelassen, identitaetZugelassen, ab2024, h']

/-- § 68 Abs 3: Wer sich beim Ausfüllen verschreibt, erhält auf Verlangen einen weiteren Stimmzettel.
    @key 10001199/p68/abs3 -/
def weitererStimmzettel (fehlerUnterlaufen verlangt : Bool) : Bool := fehlerUnterlaufen && verlangt

example : weitererStimmzettel true true = true ∧ weitererStimmzettel true false = false ∧
    weitererStimmzettel false true = false := by decide

/-- § 63 Abs 3: Zuerst stimmen Behörde, Hilfskräfte, Vertrauenspersonen und Wahlzeugen; wer in einem anderen Sprengel
    eingetragen ist, nur mit Wahlkarte vor der Behörde, bei der er Dienst verrichtet.
    @key 10001199/p63/abs3 -/
def dienstleistendeStimmtHier (imEigenenSprengel wahlkarte : Bool) : Bool := imEigenenSprengel || wahlkarte

example : dienstleistendeStimmtHier false false = false ∧ dienstleistendeStimmtHier false true = true := by decide

/-! ## Wahllokale, Fristen und Wahlzelle (§§ 52 Abs 3, 4, 6 bis 8, 57 Abs 2 bis 6, 62 Abs 1) -/

/-- § 52 Abs 3: Kundmachung ortsüblich und jedenfalls durch Anschlag am Gebäude des Wahllokals, mit Erinnerung an die
    Verbote des § 58 und Hinweis auf die Strafe. Ob sie „unverzüglich“ kam, ist nicht geprüft.
    @key 10001199/p52/abs3 -/
def kundmachungVollstaendig (wahltag : Nat) (ortsueblich anschlag erinnertVerbote hinweisStrafe : Bool) : Option Bool :=
  ab2024 wahltag (ortsueblich && anschlag && erinnertVerbote && hinweisStrafe)

/-- § 52 Abs 4: ein Wahllokal in einer angrenzenden Gemeinde im Landeswahlkreis: nur, wenn es die Ausübung oder die
    Bereitstellung „wesentlich erleichtert“, und im Einvernehmen beider Gemeindewahlbehörden. Auch dann „können“: offen.
    @key 10001199/p52/abs4 -/
def nachbarlokalZulaessig (wahltag : Nat) (angrenzendImWahlkreis einvernehmen : Bool) (erleichtert : Wertung) :
    Option Wertung :=
  ab2024 wahltag (if angrenzendImWahlkreis && einvernehmen then (if erleichtert == .nein then .nein else .offen) else .nein)

/-- § 52 Abs 5: die Zahl der besonderen Wahlbehörden ist „zugleich“ mit den besonderen Wahlsprengeln zu bestimmen und die
    Verfügung ortsüblich kundzumachen.
    @key 10001199/p52/abs5 -/
def besondereBehoerdenVerfuegt (wahltag : Nat) (zugleich kundgemacht : Bool) : Option Bool :=
  ab2024 wahltag (zugleich && kundgemacht)

/-- § 52 Abs 6: Leitsysteme sind vorzusehen; „Bis spätestens 1. Jänner 2028“ (ab dann: „Alle Wahllokale müssen“) sind alle
    Lokale barrierefrei. Davor braucht jedes Gebäude mit Wahllokalen mindestens ein barrierefreies, alle „sollen“ es nach
    den technischen Möglichkeiten sein: offen. `lokale` und `barrierefrei` zählen ein Gebäude; `none` bei unmöglichen Zahlen.
    @key 10001199/p52/abs6 -/
def barrierefreiheit (wahltag lokale barrierefrei : Nat) (leitsysteme : Bool) : Option Wertung :=
  if lokale == 0 || lokale < barrierefrei then none
  else ab2024 wahltag
    (if !leitsysteme then .nein
     else if barrierefrei == lokale then .ja
     else if barrierefrei == 0 || AVG.Fristen.tagNr 2028 1 1 ≤ wahltag then .nein
     else .offen)

/-- § 52 Abs 7 und 8: Daten an die Bundeswahlbehörde spätestens am 13. Tag, Weiterleitung an das Außenministerium
    spätestens am 9. Tag vor der Wahl.
    @key 10001199/p52/abs7
    @key 10001199/p52/abs8 -/
def datenWeiterleitung (wahltag anBundeswahlbehoerde anMinisterium : Nat) : Option (Bool × Bool) :=
  ab2024 wahltag (decide (anBundeswahlbehoerde + 13 ≤ wahltag), decide (anMinisterium + 9 ≤ wahltag))

/-- § 57 Abs 2 bis 5: unbeobachtet, mit Tisch und Stuhl oder Stehpult und Schreibunterlage, Schreibmaterial, den
    Parteilisten samt Aufstellung nach § 106 Abs 7 und ausreichend beleuchtet. Eine feste Zelle ist nicht nötig (Abs 3).
    @key 10001199/p57/abs2
    @key 10001199/p57/abs3
    @key 10001199/p57/abs4
    @key 10001199/p57/abs5 -/
def wahlzelleGeeignet (wahltag : Nat) (unbeobachtet moebelUndUnterlage schreibmaterial listen beleuchtet : Bool) :
    Option Bool :=
  ab2024 wahltag (unbeobachtet && moebelUndUnterlage && schreibmaterial && listen && beleuchtet)

/-- § 57 Abs 6: Ein barrierefrei erreichbares Wahllokal braucht mindestens eine barrierefrei benutzbare Zelle.
    @key 10001199/p57/abs6 -/
def barrierefreieZelle (wahltag : Nat) (lokalBarrierefrei : Bool) (barrierefreieZellen : Nat) : Option Bool :=
  if lokalBarrierefrei then ab2024 wahltag (decide (1 ≤ barrierefreieZellen)) else none

/-- Die Behörde, die die Wahl leitet. -/
inductive Leitung where
  | gemeindewahlbehoerde
  | sprengelwahlbehoerde
  deriving DecidableEq, Repr

/-- § 62 Abs 1: in Gemeinden mit Wahlsprengeln die Sprengelwahlbehörde, sonst die Gemeindewahlbehörde (§ 60 bleibt
    unberührt und ist nicht gerechnet).
    @key 10001199/p62/abs1 -/
def leitung (wahltag : Nat) (inSprengelEingeteilt : Bool) : Option Leitung :=
  ab2024 wahltag (if inSprengelEingeteilt then .sprengelwahlbehoerde else .gemeindewahlbehoerde)

example : kundmachungVollstaendig inkrafttreten true true true true = some true ∧
    kundmachungVollstaendig inkrafttreten true false true true = some false ∧
    nachbarlokalZulaessig inkrafttreten true true .ja = some .offen ∧
    nachbarlokalZulaessig inkrafttreten true false .ja = some .nein ∧
    nachbarlokalZulaessig inkrafttreten true true .nein = some .nein ∧
    barrierefreiheit (AVG.Fristen.tagNr 2027 12 31) 3 1 true = some .offen ∧
    barrierefreiheit (AVG.Fristen.tagNr 2028 1 1) 3 2 true = some .nein ∧
    barrierefreiheit (AVG.Fristen.tagNr 2028 1 1) 3 3 true = some .ja ∧
    barrierefreiheit (AVG.Fristen.tagNr 2024 9 29) 3 0 true = some .nein ∧
    barrierefreiheit (AVG.Fristen.tagNr 2024 9 29) 3 3 false = some .nein ∧
    barrierefreiheit (AVG.Fristen.tagNr 2024 9 29) 3 4 true = none ∧
    besondereBehoerdenVerfuegt inkrafttreten true false = some false ∧
    datenWeiterleitung 0 0 0 = none := by decide

example : datenWeiterleitung (AVG.Fristen.tagNr 2024 9 29) (AVG.Fristen.tagNr 2024 9 16) (AVG.Fristen.tagNr 2024 9 21) =
      some (true, false) ∧
    wahlzelleGeeignet inkrafttreten true true true true true = some true ∧
    wahlzelleGeeignet inkrafttreten true true true true false = some false ∧
    barrierefreieZelle inkrafttreten true 0 = some false ∧ barrierefreieZelle inkrafttreten false 0 = none ∧
    leitung inkrafttreten true = some .sprengelwahlbehoerde ∧ leitung inkrafttreten false = some .gemeindewahlbehoerde ∧
    leitung 0 true = none := by decide

/-! ## Ausweis, Stimmzettel und Wahlkuverts (§§ 67 Abs 2, 68, 70, 73 Abs 2 bis 4) -/

/-- § 67 Abs 1 und 2: eine Urkunde oder amtliche Bescheinigung, „aus der seine Identität einwandfrei ersichtlich ist“.
    Lichtbildausweise kommen „insbesondere“ in Betracht (Abs 2), ersetzen die Prüfung dieser Voraussetzung aber nicht.
    @key 10001199/p67/abs2 -/
def urkundeGenuegt (urkundeOderBescheinigung : Bool) (identitaetEinwandfrei : Wertung) : Wertung :=
  if urkundeOderBescheinigung then identitaetEinwandfrei else .nein

/-- Wer vor der Wahlbehörde wählt. -/
inductive Waehler where
  | imVerzeichnis
  /-- Wahlkartenwähler vor der Behörde seiner ursprünglichen Eintragung (§ 70 Abs 2). -/
  | wahlkarteEigeneBehoerde
  | wahlkarteAndere
  deriving DecidableEq, Repr

/-- Was der Wahlleiter übergibt bzw. verwendet wird. -/
inductive Unterlagen where
  | leeresKuvertUndStimmzettel
  | inhaltDesBriefumschlags
  | beigesKuvert
  deriving DecidableEq, Repr

/-- § 68 Abs 1: die Unterlagen je nach Wähler.
    @key 10001199/p68/abs1 -/
def unterlagen (wahltag : Nat) : Waehler → Option Unterlagen
  | .imVerzeichnis => ab2024 wahltag .leeresKuvertUndStimmzettel
  | .wahlkarteEigeneBehoerde => ab2024 wahltag .inhaltDesBriefumschlags
  | .wahlkarteAndere => ab2024 wahltag .beigesKuvert

/-- Der Ersatzstimmzettel eines Wahlkartenwählers. -/
inductive Ersatz where
  | stimmzettelDesRegionalwahlkreises
  | leererStimmzettel
  deriving DecidableEq, Repr

/-- § 68 Abs 1: Hat ein anderer Wahlkartenwähler den ausgefolgten Stimmzettel nicht mehr, erhält er den des
    Regionalwahlkreises, wenn auch der Wahlort dort liegt, sonst einen leeren. `none`: Er hat ihn noch und muss ihn
    verwenden, oder der Wahltag liegt vor 2024.
    @key 10001199/p68/abs1 -/
def ersatzStimmzettel (wahltag : Nat) (nochVorhanden gleicherRegionalwahlkreis : Bool) : Option Ersatz :=
  if wahltag < inkrafttreten || nochVorhanden then none
  else some (if gleicherRegionalwahlkreis then .stimmzettelDesRegionalwahlkreises else .leererStimmzettel)

/-- § 68 Abs 2: Ein Wahlkartenwähler, ausgenommen der nach § 70 Abs 2, hat das Kuvert zu verschließen; für Wähler im
    Verzeichnis ordnet Abs 2 das nicht an.
    @key 10001199/p68/abs2 -/
def kuvertZuVerschliessen (wahltag : Nat) (w : Waehler) : Option Bool := ab2024 wahltag (w == .wahlkarteAndere)

/-- § 70 Abs 2: Vor der Behörde der ursprünglichen Eintragung mit dem schon ausgefolgten Stimmzettel und nach Übergabe
    der Wahlkarte. Hat der Wähler den Stimmzettel nicht mehr, ist offen, ob der Ersatz nach § 68 Abs 1 genügt.
    @key 10001199/p70/abs2 -/
def abgabeEigeneBehoerde (wahltag : Nat) (ausgefolgterStimmzettel wahlkarteUebergeben : Bool) : Option Wertung :=
  ab2024 wahltag (if !wahlkarteUebergeben then .nein else if ausgefolgterStimmzettel then .ja else .offen)

/-- § 70 Abs 3: Zur Briefwahl verwendete Wahlkarten sind „während der Öffnungszeiten“ in jedem Wahllokal entgegenzunehmen.
    `none`: außerhalb der Öffnungszeiten ordnet der Satz nichts an.
    @key 10001199/p70/abs3 -/
def briefwahlkarteEntgegenzunehmen (wahltag : Nat) (inOeffnungszeit : Bool) : Option Bool :=
  if inOeffnungszeit then ab2024 wahltag true else none

/-- § 72 Abs 1 Satz 3 und § 73 Abs 2 Satz 2: Bei der Stimmabgabe im Anstaltssprengel oder vor der besonderen Wahlbehörde
    dürfen auch Wahlkartenstimmen anderer Anwesender entgegengenommen werden. `none`: ohne diese Lage ordnen die Sätze nichts
    an.
    @key 10001199/p72/abs1/satz3
    @key 10001199/p73/abs2/satz2 -/
def mitabgabeZulaessig (wahltag : Nat) (vorSonderbehoerde anwesend : Bool) : Option Bool :=
  if vorSonderbehoerde && anwesend then ab2024 wahltag true else none

/-- § 72 Abs 2: Ist ein Anstaltssprengel errichtet, müssen mobile Personen mit Behandlungs- oder Pflegebedarf, die dort
    untergebracht sind, im Wahllokal dieses Sprengels wählen, auch mit Wahlkarte. `none`: sonst ordnet Abs 2 nichts an.
    @key 10001199/p72/abs2/satz1
    @key 10001199/p72/abs2/satz2 -/
def imAnstaltssprengelZuWaehlen (wahltag : Nat) (sprengelErrichtet pflegebedarfDort mobil : Bool) : Option Bool :=
  if sprengelErrichtet && pflegebedarfDort && mobil then ab2024 wahltag true else none

/-- § 72 Abs 3 und § 73 Abs 2 Satz 1: Stimmabgabe im Liegeraum. `zustaendig`: die Behörde eines Anstaltssprengels oder die
    besondere Wahlbehörde; `eingeschraenkt`: Behandlungs- oder Pflegebedarf mit eingeschränkter Mobilität. Kommt die Behörde,
    ist das nur in Ordnung, wenn die Person unbeobachtet von den anderen ausfüllen kann. Ob sie kommt, liegt bei ihr („kann“).
    `none`: außerhalb dieser Lage ordnen die Sätze nichts an.
    @key 10001199/p72/abs3/satz1
    @key 10001199/p72/abs3/satz2
    @key 10001199/p73/abs2/satz1 -/
def liegeraumZulaessig (wahltag : Nat) (zustaendig eingeschraenkt unbeobachtet : Bool) : Option Bool :=
  if zustaendig && eingeschraenkt then ab2024 wahltag unbeobachtet else none

/-- Pflegeheim: mit eigenem Sprengel wählen Mobile dort; ans Bett darf die Behörde nur, wenn unbeobachtet ausgefüllt werden
    kann; ohne eigenen Sprengel regelt § 72 nichts. -/
theorem heim_faelle :
    imAnstaltssprengelZuWaehlen inkrafttreten true true true = some true ∧
    imAnstaltssprengelZuWaehlen inkrafttreten true true false = none ∧
    imAnstaltssprengelZuWaehlen inkrafttreten false true true = none ∧
    liegeraumZulaessig inkrafttreten true true true = some true ∧
    liegeraumZulaessig inkrafttreten true true false = some false ∧
    liegeraumZulaessig inkrafttreten false true true = none ∧
    liegeraumZulaessig inkrafttreten true false true = none ∧
    liegeraumZulaessig 0 true true true = none := by decide

/-- Wer die vor der besonderen Wahlbehörde abgegebenen Kuverts erhält und wie. -/
inductive Verbleib where
  /-- Die bestimmte Wahlbehörde bezieht sie ununterscheidbar in ihr eigenes Ergebnis ein. -/
  | zustaendigeBehoerdeEinbeziehen
  /-- Gemeindewahlbehörde, Behandlung nach § 84 Abs 4 und § 85 Abs 3 lit g. -/
  | gemeindewahlbehoerde
  deriving DecidableEq, Repr

/-- § 73 Abs 3 und 4: beige Kuverts aus anderen Gemeinden gehen „in jedem Fall“ an die Gemeindewahlbehörde.
    @key 10001199/p73/abs3
    @key 10001199/p73/abs4 -/
def verbleib (wahltag : Nat) (beigeAusAndererGemeinde : Bool) : Option Verbleib :=
  ab2024 wahltag (if beigeAusAndererGemeinde then .gemeindewahlbehoerde else .zustaendigeBehoerdeEinbeziehen)

example : urkundeGenuegt true .ja = .ja ∧ urkundeGenuegt true .nein = .nein ∧ urkundeGenuegt false .ja = .nein ∧
    unterlagen inkrafttreten .imVerzeichnis = some .leeresKuvertUndStimmzettel ∧
    unterlagen inkrafttreten .wahlkarteAndere = some .beigesKuvert ∧
    unterlagen inkrafttreten .wahlkarteEigeneBehoerde = some .inhaltDesBriefumschlags ∧
    ersatzStimmzettel inkrafttreten false true = some .stimmzettelDesRegionalwahlkreises ∧
    ersatzStimmzettel inkrafttreten false false = some .leererStimmzettel ∧
    ersatzStimmzettel inkrafttreten true false = none ∧
    kuvertZuVerschliessen inkrafttreten .wahlkarteAndere = some true ∧
    kuvertZuVerschliessen inkrafttreten .wahlkarteEigeneBehoerde = some false := by decide

example : abgabeEigeneBehoerde inkrafttreten true true = some .ja ∧
    abgabeEigeneBehoerde inkrafttreten true false = some .nein ∧
    abgabeEigeneBehoerde inkrafttreten false true = some .offen ∧
    briefwahlkarteEntgegenzunehmen inkrafttreten true = some true ∧
    briefwahlkarteEntgegenzunehmen inkrafttreten false = none ∧ briefwahlkarteEntgegenzunehmen 0 true = none ∧
    mitabgabeZulaessig inkrafttreten true true = some true ∧ mitabgabeZulaessig inkrafttreten false true = none ∧
    verbleib inkrafttreten true = some .gemeindewahlbehoerde ∧
    verbleib inkrafttreten false = some .zustaendigeBehoerdeEinbeziehen := by decide

end AustrianLawLean.NRWO.Wahlhandlung
