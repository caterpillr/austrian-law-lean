import AustrianLawLean.ASVG.Anstaltspflege144
import AustrianLawLean.ASVG.Beitraege31c73
import AustrianLawLean.ASVG.Krankenbehandlung133
import AustrianLawLean.ASVG.Vorsorge132
import AustrianLawLean.BKUVG.Leistungen

/-!
# B-KUVG: Vorsorgeuntersuchung, Krankenbehandlung, ärztliche Hilfe, Heilmittel, Rezeptgebühr und Service-Entgelt (§§ 61a bis 64, 83a)

Fassung: Gesetzesnummer `10008215`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Kranken- und Unfallversicherungsgesetz (B-KUVG):
§ 61a (`NOR40211591`), § 61b (`NOR12095536`), § 62 (`NOR40120571`), § 63 (`NOR40276457`), § 64 (`NOR40269487`), § 83a (`NOR40080841`).

Dazu ergänzend gelesen: § 292 Abs 3 (NOR40269492) zum Rezeptgebührenbetrag 2026 und BGBl. II Nr. 386/2026 § 8 zum Betrag 2027.

Zitate:
* **§ 61a Abs 1 Satz 1:** „Die Versicherten und ihre Angehörigen (§ 56) haben Anspruch auf jährlich eine Vorsorge(Gesunden)untersuchung.“
* **§ 62 Abs 2 Satz 1:** „Die Krankenbehandlung muß ausreichend und zweckmäßig sein, sie darf jedoch das Maß des Notwendigen nicht überschreiten.“
* **§ 62 Abs 4:** „Angehörigen, die sonst einen gesetzlichen Anspruch auf Krankenbehandlung haben, steht kein Anspruch auf die Leistungen der Krankenbehandlung nach diesem Bundesgesetz zu.“
* **§ 64 Abs 3 Satz 1:** „Für jedes auf einem Rezept verordnete und auf Rechnung der Versicherungsanstalt bezogene Heilmittel ist, soweit im Folgenden nicht anderes bestimmt wird, eine Rezeptgebühr in der Höhe von 4,35 € (Anm. 1) zu zahlen.“
* **§ 64 Abs 4:** „Bei anzeigepflichtigen übertragbaren Krankheiten darf eine Rezeptgebühr nicht eingehoben werden.“
* **§ 83a Satz 1:** „§ 31c ASVG ist mit der Maßgabe anzuwenden, dass in der Satzung vorzusehen ist, von welchen anspruchsberechtigten Personen ein Service-Entgelt einzuheben ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt beim OGH und VwGH (Rechtssätze zu §§ 62, 63, 64); die Rechtssätze sind nicht an den Entscheidungstexten nachgeprüft. Beim VwGH zu §§ 62 und 64 ohne Treffer.
* **OGH RS0102470** (ECLI:AT:OGH0002:1996:RS0102470): Kosten einer nicht anerkannten Behandlungsmethode (Außenseitermethode) unter engen Voraussetzungen, nicht wenn die Schulmedizin ausgereicht hätte. Im Modell ist das Teil der Wertung ausreichend, zweckmäßig, notwendig in `geschuldet`.
* **OGH RS0129249** (ECLI:AT:OGH0002:2013:RS0129249): Eine Laserbehandlung übersteigt das Maß des Notwendigen, wenn Brillen oder Kontaktlinsen die Dienstfähigkeit herstellen. Analog in die Wertung; nicht eigens gerechnet.
* **OGH RS0083917 und RS0083921** (ECLI:AT:OGH0002:1989:RS0083917, ECLI:AT:OGH0002:1989:RS0083921): Begriff des Heilmittels und der Arznei; Eingaben von `istHeilmittel`.
* **OGH RS0131108** (ECLI:AT:OGH0002:2016:RS0131108): Wahlarzt muss nach dem ÄrzteG zulässig tätig sein; die Kostenerstattung (§ 59) ist nicht Gegenstand dieses Moduls.

## Spannungen

* **Schreibfehler im Gesetzestext.** § 63 Abs 1 Z 3 nennt das ‚Psychotheraphiegesetz 2024‘; gemeint ist das Psychotherapiegesetz 2024 (Fehlerseite).
* **Rezeptgebühr 2026 ohne Vervielfachung.** § 64 Abs 3 Satz 2 sieht die jährliche Vervielfachung vor, § 292 Abs 3 nimmt 2026 aus: 2026 gilt der Betrag 2025 (7,55 Euro).

## Befunde

* **Rezeptgebühr 2027: 7,90 Euro.** Die Fortschreibung aus 7,55 Euro mit der Aufwertungszahl 1,046 ergibt genau den kundgemachten Betrag (`bkuvg_rezeptgebuehr_2027`).

## Annahmen

* Die Vorsorgeuntersuchung ist für Versicherte und Angehörige (§ 56) ein Anspruch; für andere Personen sagt § 61a nichts (offen). Ob „jährlich“ das Kalenderjahr oder zwölf Monate meint, rechnet das Modell nicht.
* Die Befreiungen der Rezeptgebühr folgen `ASVG.Rezeptgebuehr`; die Obergrenze (§ 64 Abs 6) ist eine Eingabe, ihre Höhe steht in Richtlinien.

* **Satzung (ergänzend, nicht im Wortlaut zitiert):** Satzung 2026 der BVAEB, AVSV Nr. 73/2025 (in Kraft seit 1. Jänner 2026) und 1. Änderung AVSV Nr. 31/2026 (in Kraft seit 1. Juni 2026): §§ 16, 19 und 26 Abs 5.
  Die Höhe des Behandlungsbeitrags liegt damit an der Obergrenze von 20 % (§ 63 Abs 4 Satz 2).

## Nicht modelliert

* @nicht-modelliert 10008215/p61a/abs1/satz2: Durchführung nach den Richtlinien des Dachverbandes; Inhalt der Untersuchung steht dort.
* @nicht-modelliert 10008215/p61b/t1/satz1: Aufgabe der Anstalt ohne Anspruch einer Person.
* @nicht-modelliert 10008215/p62/abs2/satz2: Ziel der Behandlung (Sollvorschrift); es fließt nur in die Wertung nach Satz 1 ein.
* @nicht-modelliert 10008215/p62/abs6/satz2: Empfänger ist, wer die Kosten getragen hat; `registrierungsErsatz` gibt nur den Betrag aus.
* @nicht-modelliert 10008215/p63/abs1/satz1: Aufzählung der Erbringer (Vertrags-, Wahlärzte, eigene Einrichtungen); ob Wahlarzt oder Vertragsarzt, ändert die Abrechnung nach § 59 (nicht hier).
* @nicht-modelliert 10008215/p63/abs2/satz1: Sollvorschrift zur Auswahl ohne eigene Rechtsfolge.
* @nicht-modelliert 10008215/p63/abs2/satz2: Organisationspflicht zur freien Wahl.
* @nicht-modelliert 10008215/p63/abs2/satz4: Anmerkung zum aufgehobenen Abs 3.
* @nicht-modelliert 10008215/p63/abs4/satz1: Die Fälle, in denen ein Behandlungsbeitrag anfällt, legt die Satzung fest; das Gesetz selbst trägt nur die Grenze; was die Satzung 2026 festlegt, steht in `satzungBehandlungsbeitrag`.
* @nicht-modelliert 10008215/p63/abs4/satz3: Rundung auf Cent (§ 22 Abs 6); das Modell rechnet ohnehin in ganzen Cent und nimmt keine Rundung eines Bruchteils vor.
* @nicht-modelliert 10008215/p63/abs4/satz4: Satzungsbefugnis zur Höhe bei pauschal oder über Fonds abgegoltenen Leistungen.
* @nicht-modelliert 10008215/p63/abs4/satz5: Orientierung der Satzung an Einzelleistungsbeiträgen.
* @nicht-modelliert 10008215/p63/abs4/satz6: Nachträgliche Vorschreibung „in der Regel“; Ordnungsvorschrift.
* @nicht-modelliert 10008215/p64/abs2/satz1: Abrechnungsweg mit den Apotheken; ob die Anstalt übernimmt, ist Eingabe von `rezeptgebuehrZuZahlen`.
* @nicht-modelliert 10008215/p64/abs2/satz2: Datenübermittlung der Apotheken bei Heilmitteln unter der Gebühr; keine Rechtsfolge für Versicherte.
* @nicht-modelliert 10008215/p64/abs2/z1: Inhalt der täglichen Datenübermittlung für die Obergrenze.
* @nicht-modelliert 10008215/p64/abs2/z2: Inhalt der monatlichen Datenübermittlung für die Forschung.
* @nicht-modelliert 10008215/p64/abs3/satz4: Zahlung an die abgebende Stelle; Zahlungsweg.
* @nicht-modelliert 10008215/p64/abs3/satz5: Vermerk auf dem Rezept.
* @nicht-modelliert 10008215/p64/abs6/satz2: Anmerkung mit früheren Beträgen.
* @nicht-modelliert 10008215/p83a/t1/satz2: Bedachtnahme der Satzung auf die Leistungsfähigkeit.

Mutationsprüfung (1. Jänner 2027): die überlebenden Mutanten vertauschen Argumente symmetrischer Funktionen (`kosmetik`, `zuzahlungenGleich`, `rezeptgebuehrFortschreibung`) oder ändern die Rundung +50 zu +51, was bei 10 und 20 % nie wirkt (gleichwertig).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 61a bis 64, 83a B-KUVG (Vorsorge, Krankenbehandlung, ärztliche Hilfe, Heilmittel, Rezeptgebühr, Service-Entgelt) | `bkuvg_rezeptgebuehr_2027`, `bkuvg_keine_rezeptgebuehr_bei_befreiung`

set_option autoImplicit false

namespace AustrianLawLean.BKUVG.KvBehandlung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Vorsorge und Volksgesundheit (§§ 61a, 61b) -/

/-- § 61a Abs 1 Satz 1: Versicherte und ihre Angehörigen (§ 56) haben Anspruch auf jährlich eine Vorsorge(Gesunden)untersuchung; für andere sagt der Satz nichts.
    @key 10008215/p61a/abs1/satz1 -/
def vorsorgeAnspruch (versichertOderAngehoerig : Bool) : Wertung := if versichertOderAngehoerig then ja else offen

/-- § 61b Satz 2: § 132c ASVG gilt entsprechend: wer führt die Maßnahme durch und ob sie (Pandemieimpfung) an die Lage gebunden ist.
    @key 10008215/p61b/t1/satz2 -/
def volksgesundheit (m : ASVG.Vorsorge132.Volksgesundheit) (whoPandemie : Wertung) :
    ASVG.Vorsorge132.Durchfuehrung × Wertung :=
  (ASVG.Vorsorge132.durchfuehrung m, ASVG.Vorsorge132.verfuegbar m whoPandemie)

theorem bkuvg_vorsorge_und_volksgesundheit :
    vorsorgeAnspruch true = ja ∧ vorsorgeAnspruch false = offen ∧
    volksgesundheit .pandemieImpfung nein = (.traeger, nein) ∧ volksgesundheit .fsmeImpfung nein = (.zuschuss, ja) := by
  decide

/-! ## Krankenbehandlung (§ 62) -/

/-- § 62 Abs 1: Die Krankenbehandlung umfaßt ärztliche Hilfe, Heilmittel, Heilbehelfe und Hilfsmittel; dazu Abs 3 Satz 3 die Anmelde- und Registrierungskosten einer Organbank.
    Wie `ASVG.Krankenbehandlung133.umfang` (dort heißt der dritte Teil Heilbehelfe).
    @key 10008215/p62/abs1/satz1
    @key 10008215/p62/abs1/z1
    @key 10008215/p62/abs1/z2
    @key 10008215/p62/abs1/z3
    @key 10008215/p62/abs3/satz3 -/
def umfang : List ASVG.Krankenbehandlung133.Teil := ASVG.Krankenbehandlung133.umfang

/-- § 62 Abs 2 Satz 1 und 3: geschuldet ist die ausreichende und zweckmäßige Behandlung, die das Maß des Notwendigen nicht übersteigt, als Sachleistung,
    soweit nichts anderes bestimmt ist.
    @key 10008215/p62/abs2/satz1
    @key 10008215/p62/abs2/satz3 -/
def krankenbehandlungGeschuldet (ausreichend zweckmaessig ueberschreitetNotwendiges : Wertung) (gesetzBestimmtAnderes : Bool) :
    Wertung × ASVG.Krankenbehandlung133.Erbringung :=
  (ASVG.Krankenbehandlung133.geschuldet ausreichend zweckmaessig ueberschreitetNotwendiges,
    ASVG.Krankenbehandlung133.erbringung gesetzBestimmtAnderes)

/-- § 62 Abs 3 Satz 1 und 2: kosmetische Behandlungen (wie § 133 Abs 3 ASVG; statt Arbeitsfähigkeit die Dienstfähigkeit).
    @key 10008215/p62/abs3/satz1
    @key 10008215/p62/abs3/satz2 -/
def kosmetik (beseitigtKrankheitszustand dienstfaehigkeit berufsgruende : Wertung) : ASVG.Krankenbehandlung133.Kosmetik :=
  ASVG.Krankenbehandlung133.kosmetik beseitigtKrankheitszustand dienstfaehigkeit berufsgruende

/-- § 62 Abs 4 und 5: Anspruch auf Krankenbehandlung nach dem B-KUVG nach diesen Absätzen: `nein` für Angehörige mit anderem gesetzlichen Anspruch (Abs 4) und in Anstaltspflege, soweit die Leistungen
    dort nach dem KAKuG zu gewähren sind (Abs 5); sonst sagen sie nichts (`offen`).
    @key 10008215/p62/abs4
    @key 10008215/p62/abs5 -/
def krankenbehandlungNachAbs4und5 (istAngehoerig andererGesetzlicherAnspruch : Bool) (inAnstaltspflege vonAnstaltZuGewaehren : Wertung) :
    Wertung :=
  if istAngehoerig && andererGesetzlicherAnspruch then nein
  else if und inAnstaltspflege vonAnstaltZuGewaehren = ja then nein else offen

/-- § 62 Abs 6 Satz 1 und 3: Notwendige Anmelde- und Registrierungskosten einer Organtransplantation übernimmt die Anstalt; die Satzung kann eine Obergrenze vorsehen (Cent).
    @key 10008215/p62/abs6/satz1
    @key 10008215/p62/abs6/satz3 -/
def registrierungsErsatz (notwendig : Wertung) (kosten : Nat) (obergrenze : Option Nat) : Option Nat :=
  ASVG.Anstaltspflege144.registrierungsErsatz notwendig kosten obergrenze

theorem bkuvg_krankenbehandlung_beispiele :
    umfang.length = 4 ∧
    krankenbehandlungGeschuldet ja ja nein false = (ja, .sachleistung) ∧ krankenbehandlungGeschuldet ja ja ja false = (nein, .sachleistung) ∧
    krankenbehandlungGeschuldet ja ja nein true = (ja, .nachSonderregel) ∧
    kosmetik nein ja nein = .freiwillig ∧ kosmetik ja nein nein = .krankenbehandlung ∧
    krankenbehandlungNachAbs4und5 true true nein nein = nein ∧ krankenbehandlungNachAbs4und5 false true nein nein = offen ∧
    krankenbehandlungNachAbs4und5 false false ja ja = nein ∧ krankenbehandlungNachAbs4und5 false false ja nein = offen ∧
    registrierungsErsatz ja 1000 (some 800) = some 800 ∧ registrierungsErsatz nein 1000 none = some 0 := by
  decide

/-! ## Ärztliche Hilfe (§ 63) -/

/-- § 63 Abs 1: Der ärztlichen Hilfe gleichgestellt sind (Z 1 bis 4) Physio-, Logo- und Ergotherapie und Heilmasseur auf Verschreibung, Diagnostik auf Verschreibung oder
    psychotherapeutische Zuweisung, klinisch-psychologische und psychotherapeutische Behandlung mit ärztlicher Untersuchung vor der zweiten Behandlung
    (wie § 135 Abs 1 ASVG, `ASVG.Krankenbehandlung133.gleichgestellt`).
    @key 10008215/p63/abs1/satz2
    @key 10008215/p63/abs1/z1/satz1
    @key 10008215/p63/abs1/z1/lita
    @key 10008215/p63/abs1/z1/litb
    @key 10008215/p63/abs1/z1/litc
    @key 10008215/p63/abs1/z1/s1
    @key 10008215/p63/abs1/z2/satz1
    @key 10008215/p63/abs1/z2/lita
    @key 10008215/p63/abs1/z2/litb
    @key 10008215/p63/abs1/z2/s1
    @key 10008215/p63/abs1/z3
    @key 10008215/p63/abs1/z4 -/
def aerztlicherHilfeGleichgestellt (b : ASVG.Krankenbehandlung133.Behandlung) (n : ASVG.Krankenbehandlung133.Nachweise) (tag : Datum) :
    Option Wertung :=
  ASVG.Krankenbehandlung133.gleichgestellt b n tag

/-- § 63 Abs 2 Satz 3: Zuzahlungen müssen in Ambulatorien, bei Vertragsärzten und Vertrags-Gruppenpraxen gleich hoch sein.
    @key 10008215/p63/abs2/satz3 -/
def zuzahlungenGleich (ambulatorium vertragsarzt gruppenpraxis : Nat) : Bool :=
  ASVG.Krankenbehandlung133.zuzahlungenGleich ambulatorium vertragsarzt gruppenpraxis

/-- § 63 Abs 4 Satz 9: Bei besonderer sozialer Schutzbedürftigkeit kann die Anstalt vom Behandlungsbeitrag absehen oder ihn rückerstatten; ein Anspruch ist das nicht.
    @key 10008215/p63/abs4/satz9 -/
def behandlungsbeitragNachsicht (besondereSchutzbeduerftigkeit : Wertung) : Wertung :=
  if besondereSchutzbeduerftigkeit = nein then nein else offen

/-- § 63 Abs 4 Satz 2: Der Kostenanteil (Behandlungsbeitrag) darf 20 % der dem Versicherungsträger erwachsenden Kosten nicht überschreiten (Cent; gerechnet in `BKUVG.Leistungen.zulaessig`).
    @key 10008215/p63/abs4/satz2 -/
def behandlungsbeitragZulaessig (beitrag kosten : Nat) : Bool := Leistungen.zulaessig beitrag kosten

/-- § 63 Abs 4 Satz 7 und 8: Zahlbarkeit binnen eines Monats nach Vorschreibung, danach 10 v. H. Zuschlag (gerechnet in `BKUVG.Leistungen.behandlungsbeitragNachZahlung`).
    @key 10008215/p63/abs4/satz7
    @key 10008215/p63/abs4/satz8 -/
def behandlungsbeitragBeiZahlung (beitrag : Nat) (vorschreibung zahlung : Datum) : Nat :=
  Leistungen.behandlungsbeitragNachZahlung beitrag vorschreibung zahlung

theorem bkuvg_behandlungsbeitrag_grenzen :
    behandlungsbeitragZulaessig 1000 5000 = true ∧ behandlungsbeitragZulaessig 1001 5000 = false ∧
    behandlungsbeitragBeiZahlung 1000 ⟨2027, 2, 5⟩ ⟨2027, 3, 5⟩ = 1000 ∧ behandlungsbeitragBeiZahlung 1000 ⟨2027, 2, 5⟩ ⟨2027, 3, 6⟩ = 1100 := by
  decide

theorem bkuvg_aerztliche_hilfe_beispiele :
    aerztlicherHilfeGleichgestellt .psychotherapie ⟨true, false, false, 2, false⟩ ⟨2027, 1, 4⟩ = some nein ∧
    aerztlicherHilfeGleichgestellt .psychotherapie ⟨true, false, false, 2, true⟩ ⟨2027, 1, 4⟩ = some ja ∧
    aerztlicherHilfeGleichgestellt .physiotherapie ⟨true, true, false, 1, false⟩ ⟨2027, 1, 4⟩ = some ja ∧
    aerztlicherHilfeGleichgestellt .physiotherapie ⟨true, false, false, 1, false⟩ ⟨2027, 1, 4⟩ = some nein ∧
    zuzahlungenGleich 5 5 5 = true ∧ zuzahlungenGleich 5 6 5 = false ∧
    behandlungsbeitragNachsicht nein = nein ∧ behandlungsbeitragNachsicht ja = offen ∧ behandlungsbeitragNachsicht offen = offen := by
  decide

/-! ## Heilmittel und Rezeptgebühr (§ 64) -/

/-- § 64 Abs 1: Heilmittel sind die notwendigen Arzneien und die sonstigen Mittel, die der Beseitigung oder Linderung der Krankheit oder der Sicherung des Heilerfolges dienen.
    @key 10008215/p64/abs1/satz1
    @key 10008215/p64/abs1/z1
    @key 10008215/p64/abs1/z2 -/
def istHeilmittel (notwendigeArznei dientBeseitigungLinderungOderHeilerfolg : Wertung) : Wertung :=
  oder notwendigeArznei dientBeseitigungLinderungOderHeilerfolg

/-- § 64 Abs 3 Satz 1: die Rezeptgebühr je Heilmittel in Cent: 2025 755 (Anmerkung), 2026 ebenfalls 755 (§ 292 Abs 3: nicht vervielfacht), 2027 790 (BGBl. II Nr. 386/2026 § 8 Z 2).
    Andere Jahre `none` (nicht belegt).
    @key 10008215/p64/abs3/satz1 -/
def rezeptgebuehr : Nat → Option Nat
  | 2025 => some 755
  | 2026 => some 755
  | 2027 => some 790
  | _ => none

/-- § 64 Abs 3 Satz 2 und 3: der Vorjahresbetrag mal Aufwertungszahl (Tausendstel), auf fünf Cent gerundet (`ASVG.RezeptgebuehrAufwertung.fortschreibung`).
    @key 10008215/p64/abs3/satz2
    @key 10008215/p64/abs3/satz3 -/
def rezeptgebuehrFortschreibung (vorjahr aufwertungszahl : Nat) : Nat :=
  ASVG.RezeptgebuehrAufwertung.fortschreibung vorjahr aufwertungszahl

/-- § 64 Abs 3 bis 6 und § 77 Abs 1 (Heilmittel bei Mutterschaft): die je Heilmittel einzuhebende Gebühr. Keine Gebühr ohne Rezept, ohne Bezug auf Rechnung der Anstalt, bei einem
    Kassenverkaufspreis unter der Gebühr, bei anzeigepflichtiger übertragbarer Krankheit (Abs 4), bei besonderer sozialer Schutzbedürftigkeit (Abs 5) und nach Erreichen der
    Obergrenze (Abs 6). `none`, wenn für das Jahr kein Betrag belegt ist.
    @key 10008215/p64/abs4
    @key 10008215/p64/abs5
    @key 10008215/p64/abs6/satz1
    @key 10008215/p77/abs1 -/
def rezeptgebuehrZuZahlen (jahr kassenverkaufspreis : Nat) (aufRezept aufRechnungDerAnstalt : Bool) (b : ASVG.Rezeptgebuehr.Befreiung) :
    Option Nat :=
  (rezeptgebuehr jahr).map (fun g => ASVG.Rezeptgebuehr.einzuheben g kassenverkaufspreis aufRezept aufRechnungDerAnstalt b)

/-- Die Fortschreibung aus dem Betrag 2026 (zugleich 2025) mit der Aufwertungszahl 1,046 ergibt den kundgemachten Betrag 2027; ohne § 292 Abs 3 wäre 2026 mit der Zahl 1,073 ein höherer Betrag gewesen. -/
theorem bkuvg_rezeptgebuehr_2027 :
    rezeptgebuehrFortschreibung 755 1046 = 790 ∧ rezeptgebuehr 2027 = some 790 ∧ rezeptgebuehr 2026 = rezeptgebuehr 2025 ∧
    rezeptgebuehrFortschreibung 755 1073 = 810 ∧ rezeptgebuehr 2028 = none := by
  decide

/-- Keine Gebühr bei jeder der drei Befreiungen, bei einem Preis unter der Gebühr, ohne Rezept oder ohne Bezug auf Rechnung der Anstalt. -/
theorem bkuvg_keine_rezeptgebuehr_bei_befreiung :
    rezeptgebuehrZuZahlen 2027 2000 true true {} = some 790 ∧
    rezeptgebuehrZuZahlen 2027 2000 true true { uebertragbareKrankheit := true } = some 0 ∧
    rezeptgebuehrZuZahlen 2027 2000 true true { schutzbeduerftig := true } = some 0 ∧
    rezeptgebuehrZuZahlen 2027 2000 true true { obergrenzeErreicht := true } = some 0 ∧
    rezeptgebuehrZuZahlen 2027 789 true true {} = some 0 ∧ rezeptgebuehrZuZahlen 2027 790 true true {} = some 790 ∧
    rezeptgebuehrZuZahlen 2027 2000 false true {} = some 0 ∧ rezeptgebuehrZuZahlen 2027 2000 true false {} = some 0 ∧
    rezeptgebuehrZuZahlen 2028 2000 true true {} = none := by
  decide

theorem bkuvg_heilmittel_begriff :
    istHeilmittel ja nein = ja ∧ istHeilmittel nein ja = ja ∧ istHeilmittel nein nein = nein ∧ istHeilmittel nein offen = offen := by decide

/-! ## Satzung 2026 der BVAEB: was tatsächlich zu zahlen ist (AVSV Nr. 73/2025 und Nr. 31/2026) -/

/-- Satzung § 16 Abs 1: Behandlungsbeitrag in Hundertsteln des Vertragshonorars. Die Satzung 2026 gilt seit 1. Jänner 2026 mit 10, seit der 1. Änderung ab 1. Juni 2026 mit 20. Für frühere Tage keine
    Antwort. -/
def satzungBeitragsProzent (tag : Datum) : Option Nat :=
  if tag.lt ⟨2026, 1, 1⟩ then none else if tag.lt ⟨2026, 6, 1⟩ then some 10 else some 20

/-- Satzung § 16 Abs 1 und 2: Behandlungsbeitrag in Cent bei Vertragspartnern. `erfassteLeistung`: eine der in Abs 1 Z 1 bis 8 genannten Leistungen (Grundhonorar, Gespräche, Bildgebung, Labor,
    Physio- und Psychotherapie, EKG, Ergometrie). Ausgenommen sind anzeigepflichtige übertragbare Krankheiten, Waisen und die in Abs 2 Z 2 lit b genannten Angehörigen (`ausgenommenePerson`) und
    Leistungen nach § 53a Abs 1 B-KUVG. Die Rundung auf ganze Cent ist kaufmännisch. -/
def satzungBehandlungsbeitrag (tag : Datum) (honorar : Nat) (erfassteLeistung uebertragbareKrankheit ausgenommenePerson leistungNach53a : Bool) : Option Nat :=
  (satzungBeitragsProzent tag).map (fun p =>
    if !erfassteLeistung || uebertragbareKrankheit || ausgenommenePerson || leistungNach53a then 0 else (honorar * p + 50) / 100)

/-- Satzung § 19 Abs 2: Behandlungsbeitrag bei Zahnbehandlung und Zahnersatz in Hundertsteln. Bei konservierend-chirurgischer Behandlung und Zahnersatz wie § 16 (10, ab Juni 2026 20; nicht für die
    ausgenommenen Personen), bei den Kieferregulierungen nach § 21 Abs 1 Z 4 und 5 immer 20. -/
def satzungZahnProzent (tag : Datum) (kieferorthopaedieZ4Z5 ausgenommenePerson : Bool) : Option Nat :=
  (satzungBeitragsProzent tag).map (fun p => if kieferorthopaedieZ4Z5 then 20 else if ausgenommenePerson then 0 else p)

/-- Satzung § 26 Abs 5 (seit 1. Juni 2026): Kostenanteil bei einem Transport in Höhe einer Rezeptgebühr je Wegstrecke. Ausgenommen sind Transporte zu Dialyse, zur Chemo-, Strahlen- oder
    Immuntherapie bei einer Krebserkrankung, bei Lebensgefahr und die nach § 16 Abs 2 ausgenommenen Fälle. Vor Juni 2026 keine Antwort. -/
def satzungTransportAnteil (tag : Datum) (wegstrecken : Nat) (dialyseOderTumortherapie lebensgefahr ausgenommen : Bool) : Option Nat :=
  if tag.lt ⟨2026, 6, 1⟩ then none
  else (rezeptgebuehr tag.jahr).map (fun g => if dialyseOderTumortherapie || lebensgefahr || ausgenommen then 0 else g * wegstrecken)

theorem bkuvg_satzung_behandlungsbeitrag :
    satzungBeitragsProzent ⟨2025, 12, 31⟩ = none ∧ satzungBeitragsProzent ⟨2026, 1, 1⟩ = some 10 ∧ satzungBeitragsProzent ⟨2026, 5, 31⟩ = some 10 ∧
    satzungBeitragsProzent ⟨2026, 6, 1⟩ = some 20 ∧ satzungBehandlungsbeitrag ⟨2027, 1, 7⟩ 5000 true false false false = some 1000 ∧
    satzungBehandlungsbeitrag ⟨2027, 1, 7⟩ 5003 true false false false = some 1001 ∧ satzungBehandlungsbeitrag ⟨2027, 1, 7⟩ 5000 false false false false = some 0 ∧
    satzungBehandlungsbeitrag ⟨2027, 1, 7⟩ 5000 true true false false = some 0 ∧ satzungBehandlungsbeitrag ⟨2027, 1, 7⟩ 5000 true false true false = some 0 ∧
    satzungBehandlungsbeitrag ⟨2027, 1, 7⟩ 5000 true false false true = some 0 ∧ satzungZahnProzent ⟨2026, 5, 31⟩ false false = some 10 ∧
    satzungZahnProzent ⟨2026, 5, 31⟩ true false = some 20 ∧ satzungZahnProzent ⟨2027, 1, 7⟩ false true = some 0 ∧ satzungZahnProzent ⟨2027, 1, 7⟩ true true = some 20 ∧
    satzungZahnProzent ⟨2027, 1, 7⟩ false false = some 20 ∧ satzungBehandlungsbeitrag ⟨2026, 2, 2⟩ 5005 true false false false = some 501 := by
  decide

theorem bkuvg_satzung_transport :
    satzungTransportAnteil ⟨2026, 5, 31⟩ 2 false false false = none ∧ satzungTransportAnteil ⟨2026, 6, 1⟩ 2 false false false = some 1510 ∧
    satzungTransportAnteil ⟨2027, 2, 1⟩ 2 false false false = some 1580 ∧ satzungTransportAnteil ⟨2027, 2, 1⟩ 2 true false false = some 0 ∧
    satzungTransportAnteil ⟨2027, 2, 1⟩ 2 false true false = some 0 ∧ satzungTransportAnteil ⟨2027, 2, 1⟩ 2 false false true = some 0 ∧
    satzungTransportAnteil ⟨2028, 2, 1⟩ 2 false false false = none := by
  decide

/-! ## Service-Entgelt (§ 83a) -/

/-- § 83a Satz 1: § 31c ASVG gilt, die Satzung sieht vor, von wem das Service-Entgelt einzuheben ist (`satzungErfasst`); bei `nein` zahlt die Person nichts, bei `offen`
    keine Antwort. Höhe nach § 31c ASVG (Cent, ab 2027 belegt: `ASVG.Beitraege31c73.serviceEntgelt`), samt den Befreiungen dort.
    @key 10008215/p83a/t1/satz1 -/
def serviceEntgelt (satzungErfasst : Wertung) (jahr : Nat) (befreiung : Option ASVG.Beitraege31c73.Befreiung) : Option Nat :=
  match satzungErfasst with
  | ja => ASVG.Beitraege31c73.serviceEntgelt jahr befreiung
  | nein => some 0
  | offen => none

theorem bkuvg_service_entgelt_beispiele :
    serviceEntgelt ja 2027 none = some 2810 ∧ serviceEntgelt ja 2027 (some .richtlinien) = some 0 ∧
    serviceEntgelt nein 2027 none = some 0 ∧ serviceEntgelt offen 2027 none = none ∧ serviceEntgelt ja 2026 none = none := by
  decide

end AustrianLawLean.BKUVG.KvBehandlung
