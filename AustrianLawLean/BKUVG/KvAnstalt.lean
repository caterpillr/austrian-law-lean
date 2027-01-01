import AustrianLawLean.ASVG.Anstaltspflege144
import AustrianLawLean.ASVG.Krankenbehandlung133
import AustrianLawLean.BKUVG.Leistungen
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.GSVG.KvGeld

/-!
# B-KUVG: Anstaltspflege, Pflegekostenzuschuss, medizinische Hauskrankenpflege, Reise- und Transportkosten (§§ 66 bis 68a, 71, 82, 83)

Fassung: Gesetzesnummer `10008215`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Kranken- und Unfallversicherungsgesetz (B-KUVG):
§ 66 (`NOR40178553`), § 67 (`NOR12095544`), § 68 (`NOR40264450`), § 68a (`NOR40016212`), § 71 (`NOR12116107`), § 82 (`NOR12095562`), § 83 (`NOR40021530`).

Zitate:
* **§ 66 Abs 1 Satz 1:** „Wenn und solange es die Art der Krankheit erfordert, ist Pflege in einer Krankenanstalt zu gewähren.“
* **§ 66 Abs 3:** „Ist die Anstaltspflege oder die medizinische Hauskrankenpflege nicht durch die Notwendigkeit ärztlicher Behandlung bedingt, so wird sie nicht gewährt.“
* **§ 71 Abs 5 Satz 1:** „Die medizinische Hauskrankenpflege wird für ein und denselben Versicherungsfall für die Dauer von längstens vier Wochen gewährt.“
* **§ 83 Abs 1 Schlussteil Satz 1:** „notwendig sind und sich nicht aus der Benützung öffentlicher Verkehrsmittel innerhalb des Stadtgebietes (Straßenbahn, Autobus) ergeben, können nach Maßgabe der Bestimmungen der Satzung ersetzt werden, wenn die Entfernung mehr als 5 km beträgt.“
* **§ 83 Abs 4:** „Bergungskosten und die Kosten der Beförderung bis ins Tal sind bei Unfällen in Ausübung von Sport und Touristik nicht zu ersetzen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt beim OGH (Rechtssätze zu § 66 und § 83, nicht an den Entscheidungstexten nachgeprüft) und beim VwGH (ohne Treffer zu §§ 66, 83).
* **OGH RS0109901, RS0109903** (ECLI:AT:OGH0002:1998:RS0109901, ECLI:AT:OGH0002:1998:RS0109903): Die Unterbringung in einer Pflegeanstalt für chronisch Kranke ist keine Anstaltspflege (dort zum GSVG, wortgleiche Regel in § 66 Abs 4); eine solche Anstalt schließt den Anspruch von vornherein aus.

## Spannungen

### § 82 und § 83 Abs 1

* **Art:** Ergänzung
* **Wortlaut:** § 82 sagt, die Reisekosten „sind“ im notwendigen Ausmaß zu übernehmen; § 83 Abs 1 sagt, sie „können“ nach der Satzung ersetzt werden.
* **Rechtsprechung:** nicht gefunden (Abfragen zu § 83 ohne Treffer).
* **Modell:** Bei ärztlicher Behandlung ist das Ergebnis offen, wenn die Voraussetzungen erfüllt sind; bei der Vorsorgeuntersuchung ist wegen § 61a Abs 2 (‚sind … zu ersetzen‘) zu ersetzen.

**Reine Wortlautfragen**
* § 66 Abs 4 nimmt nur Pflegeanstalten für chronisch Kranke aus; anders als § 144 Abs 4 ASVG nicht die Rehabilitations-Sonderkrankenanstalt. Dafür schließt § 71 Abs 6 dort die Hauskrankenpflege aus.

## Befunde

* **Hauskrankenpflege länger als vier Wochen nur mit Bewilligung** (`bkuvg_hkp_vier_wochen`).
* **Fahrtkosten erst ab mehr als fünf Kilometern** (`bkuvg_fahrtkosten_fuenf_km`).

## Annahmen

* „Vier Wochen“ sind 28 Tage desselben Versicherungsfalls (wie `ASVG.Anstaltspflege144.hauskrankenpflege`).
* Die Anzeigefrist des § 67 läuft „binnen acht Tagen“ ab der Aufnahme; das Ende auf Samstag, Sonntag oder Feiertag wird wie bei den Meldefristen offen ausgegeben.
* Der Satzungsbetrag des Pflegekostenzuschusses ist ein Betrag je Verpflegstag.

* **Satzung (ergänzend, nicht im Wortlaut zitiert):** Satzung 2026 der BVAEB, AVSV Nr. 73/2025, §§ 24 und 25: Fahrtkosten erst ab mehr als 20 km, ohne Rechtsanspruch. Die Transportkostenanteile stehen in `KvBehandlung`.

## Nicht modelliert

* @nicht-modelliert 10008215/p68/abs1: Grundsatzbestimmung über die Beziehungen zu den Krankenanstalten (§ 148 ASVG); Verträge der Anstalt, kein Anspruch einer Person.
* @nicht-modelliert 10008215/p68/abs2/satz1: Inhalt und Form der Verträge.
* @nicht-modelliert 10008215/p68/abs2/satz3: Pflicht der Krankenanstalten zur e-card.
* @nicht-modelliert 10008215/p68/abs3: Verweis auf § 149 ASVG für andere Krankenanstalten (Verträge und Zahlungen).
* @nicht-modelliert 10008215/p71/abs2: Aufzählung, durch wen die Hauskrankenpflege erbracht wird.
* @nicht-modelliert 10008215/p83/abs1/s1/satz2: Ausmaß des Ersatzes und des Kostenanteils in der Satzung; die Satzungshöchstbeträge für Fahrten stehen in `satzungFahrtkostenHoechstens`.

Mutationsprüfung (1. Jänner 2027): die überlebenden Mutanten vertauschen Argumente symmetrischer Verknüpfungen; bei `pflege` führen beide Reihenfolgen zu demselben Ergebnis (gleichwertig).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 66 bis 68a, 71, 82, 83 B-KUVG (Anstalts- und Hauskrankenpflege, Reise- und Transportkosten), OGH RS0109901, RS0109903 | `bkuvg_hkp_vier_wochen`, `bkuvg_fahrtkosten_fuenf_km`

set_option autoImplicit false

namespace AustrianLawLean.BKUVG.KvAnstalt

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Anstaltspflege (§§ 66, 67, 68) -/

/-- Welche Pflege zu gewähren ist. -/
inductive Pflegeform where
  | anstaltspflege
  | hauskrankenpflege
  | keine
  | offen
  deriving DecidableEq, Repr

/-- § 66 Abs 1 und 3: Erfordert die Art der Krankheit Pflege (`pflegeErforderlich`), ist Anstaltspflege zu gewähren (Satz 1); lässt sie medizinische Hauskrankenpflege zu, ist diese stattdessen zu gewähren
    (Satz 2); ist sie nicht möglich, Anstaltspflege (Satz 3); ohne Notwendigkeit ärztlicher Behandlung keines von beiden (Abs 3). Erfordert die Krankheit keine Pflege, keines.
    @key 10008215/p66/abs1/satz1
    @key 10008215/p66/abs1/satz2
    @key 10008215/p66/abs1/satz3
    @key 10008215/p66/abs3 -/
def pflege (behandlungNoetig pflegeErforderlich : Wertung) (hauskrankenpflegeZulaessig hauskrankenpflegeMoeglich : Bool) : Pflegeform :=
  match ASVG.Anstaltspflege144.aerztlichBedingt behandlungNoetig pflegeErforderlich with
  | nein => .keine
  | .offen => .offen
  | ja =>
    match ASVG.Anstaltspflege144.form hauskrankenpflegeZulaessig hauskrankenpflegeMoeglich with
    | .hauskrankenpflege => .hauskrankenpflege
    | .anstaltspflege | .anstaltspflegeKann => .anstaltspflege

/-- § 66 Abs 2 Z 1 bis 4: Die erkrankte Person muss sich der Anstaltspflege unterziehen, wenn die Pflege zu Hause nicht gewährleistet ist, Beobachtung nötig ist, sie wiederholt der Krankenordnung
    zuwiderhandelte oder die Krankheit ansteckend ist.
    @key 10008215/p66/abs2/satz1
    @key 10008215/p66/abs2/z1
    @key 10008215/p66/abs2/z2
    @key 10008215/p66/abs2/z3
    @key 10008215/p66/abs2/z4 -/
def pflichtZurAnstaltspflege (nichtBeiHaeuslicherPflege beobachtungNoetig wiederholtZuwidergehandelt ansteckend : Wertung) : Wertung :=
  ASVG.Anstaltspflege144.pflichtZurAnstaltspflege nichtBeiHaeuslicherPflege beobachtungNoetig wiederholtZuwidergehandelt ansteckend

/-- § 66 Abs 4: Die Unterbringung in einer Pflegeanstalt für chronisch Kranke, die ärztliche Betreuung und besondere Pflege brauchen, ist keine Anstaltspflege; sonst sagt der Absatz nichts.
    @key 10008215/p66/abs4 -/
def giltAlsAnstaltspflege (pflegeanstaltChronisch : Bool) : Wertung := if pflegeanstaltChronisch then nein else offen

/-- § 67: Eine Vertrags-Krankenanstalt hat die Aufnahme binnen acht Tagen der Anstalt anzuzeigen; ohne Vertrag sagt der Paragraf nichts.
    @key 10008215/p67/t1 -/
def aufnahmeAnzeigeRechtzeitig (vertragsanstalt : Bool) (aufnahme anzeige : Datum) : Wertung :=
  if vertragsanstalt then AustrianLawLean.Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung (aufnahme.plusTage 8) anzeige else offen

/-- § 68 Abs 2 Satz 2: Bis zum vollendeten 14. Lebensjahr ist die Identität nur im Zweifelsfall zu prüfen. `true`: der Satz schränkt die Prüfung ein.
    @key 10008215/p68/abs2/satz2 -/
def identitaetNurImZweifel (geburtstag tag : Datum) : Bool := tag.lt (geburtstag.plusJahre 14)

/-! ## Pflegekostenzuschuss (§ 68a) -/

/-- § 68a Satz 1: Bei anderweitiger Inanspruchnahme der (notwendigen) Anstaltspflege gebührt ein Pflegekostenzuschuss.
    @key 10008215/p68a/t1/satz1 -/
def pflegekostenzuschussAnspruch (notwendig : Wertung) (anderweitigeInanspruchnahme : Bool) : Wertung := und notwendig (ofBool anderweitigeInanspruchnahme)

/-- § 68a Satz 2 und 3: Höhe in Cent. In einer Anstalt nach § 149 Abs 3 erster Satz ASVG ohne Vertrag der Betrag aus § 149 Abs 3 vorletzter Satz ASVG (`betrag149`), sonst der Satzungsbetrag je
    Verpflegstag (Durchschnitt der Fondsmittel); ohne bekannten Betrag `none`.
    @key 10008215/p68a/t1/satz2
    @key 10008215/p68a/t1/satz3 -/
def pflegekostenzuschussBetrag (anstaltOhneVertragNach149 : Bool) (betrag149 satzungJeTag : Option Nat) (tage : Nat) : Option Nat :=
  if anstaltOhneVertragNach149 then betrag149 else ASVG.Anstaltspflege144.zuschussBetrag satzungJeTag tage

theorem bkuvg_anstaltspflege_beispiele :
    pflege ja ja false false = .anstaltspflege ∧ pflege ja ja true true = .hauskrankenpflege ∧ pflege ja ja true false = .anstaltspflege ∧
    pflege nein ja true true = .keine ∧ pflege ja nein false false = .keine ∧ pflege offen ja false false = .offen ∧
    pflichtZurAnstaltspflege nein nein nein ja = ja ∧ pflichtZurAnstaltspflege nein nein nein nein = nein ∧
    giltAlsAnstaltspflege true = nein ∧ giltAlsAnstaltspflege false = offen ∧
    pflegekostenzuschussAnspruch ja true = ja ∧ pflegekostenzuschussAnspruch ja false = nein ∧ pflegekostenzuschussAnspruch nein true = nein ∧
    pflegekostenzuschussBetrag false none (some 20000) 3 = some 60000 ∧ pflegekostenzuschussBetrag true (some 50000) (some 20000) 3 = some 50000 ∧
    pflegekostenzuschussBetrag false none none 3 = none := by
  decide

theorem bkuvg_aufnahme_und_identitaet :
    aufnahmeAnzeigeRechtzeitig true ⟨2027, 1, 4⟩ ⟨2027, 1, 12⟩ = ja ∧ aufnahmeAnzeigeRechtzeitig true ⟨2027, 1, 4⟩ ⟨2027, 1, 13⟩ = nein ∧
    aufnahmeAnzeigeRechtzeitig false ⟨2027, 1, 4⟩ ⟨2027, 1, 13⟩ = offen ∧
    identitaetNurImZweifel ⟨2013, 3, 4⟩ ⟨2027, 3, 3⟩ = true ∧ identitaetNurImZweifel ⟨2013, 3, 4⟩ ⟨2027, 3, 4⟩ = false := by
  decide +kernel

/-! ## Medizinische Hauskrankenpflege (§ 71) -/

/-- § 71 Abs 1, Abs 3 Satz 1, Abs 5 und 6: Sachleistung am Tag, wenn die Art der Krankheit sie erfordert, ärztliche Behandlung nötig ist (§ 66 Abs 3), sie ärztlich angeordnet ist, die Person nicht in
    einer Pflegeanstalt für chronisch Kranke oder Rehabilitations-Sonderkrankenanstalt ist, die Leistung zur Hauskrankenpflege gehört und höchstens der 28. Tag desselben Versicherungsfalls läuft
    (`tageGewaehrt` mit heute) oder eine chef- oder kontrollärztliche Bewilligung vorliegt.
    @key 10008215/p71/abs1
    @key 10008215/p71/abs3/satz1
    @key 10008215/p71/abs3/satz2
    @key 10008215/p71/abs3/satz3
    @key 10008215/p71/abs5/satz1
    @key 10008215/p71/abs5/satz2
    @key 10008215/p71/abs6 -/
def hauskrankenpflege (artErfordert behandlungNoetig : Wertung) (aerztlicheAnordnung inPflegeOderRehaAnstalt : Bool) (leistung : ASVG.Anstaltspflege144.Leistung)
    (tageGewaehrt : Nat) (bewilligung : Bool) : Wertung :=
  ASVG.Anstaltspflege144.hauskrankenpflege artErfordert behandlungNoetig aerztlicheAnordnung inPflegeOderRehaAnstalt leistung tageGewaehrt bewilligung

/-- § 71 Abs 4: Wer weder Vertragspartner noch eigene Einrichtungen in Anspruch genommen hat, erhält Kostenersatz nach § 59.
    @key 10008215/p71/abs4 -/
def hauskrankenpflegeKostenersatz (vertragspartnerOderEigene : Bool) (anspruch : Wertung) : Wertung :=
  ASVG.Anstaltspflege144.kostenersatz vertragspartnerOderEigene anspruch

theorem bkuvg_hkp_vier_wochen :
    hauskrankenpflege ja ja true false .medizinischOderQualifiziert 28 false = ja ∧ hauskrankenpflege ja ja true false .medizinischOderQualifiziert 29 false = nein ∧
    hauskrankenpflege ja ja true false .medizinischOderQualifiziert 29 true = ja ∧ hauskrankenpflege ja ja false false .medizinischOderQualifiziert 1 false = nein ∧
    hauskrankenpflege ja ja true true .medizinischOderQualifiziert 1 false = nein ∧ hauskrankenpflege ja ja true false .grundpflege 1 false = nein ∧
    hauskrankenpflege ja ja true false .haushalt 1 false = nein ∧ hauskrankenpflegeKostenersatz false ja = ja ∧ hauskrankenpflegeKostenersatz true ja = nein := by
  decide

/-! ## Reise-, Fahrt- und Transportkosten (§§ 82, 83) -/

/-- § 82: Für die Inanspruchnahme der Pflichtleistungen aus Krankheit und Mutterschaft sind die Kosten im notwendigen Ausmaß nach den folgenden Bestimmungen zu übernehmen.
    @key 10008215/p82/t1 -/
def reisekostenImAusmass (pflichtleistungKrankheitOderMutterschaft notwendig : Wertung) : Wertung := und pflichtleistungKrankheitOderMutterschaft notwendig

/-- § 83 Abs 1: Die Voraussetzungen des Ersatzes: notwendig, nicht aus der Benützung öffentlicher Verkehrsmittel im Stadtgebiet, Behandlung nachgewiesen, Entfernung mehr als 5 km
    (`meter`); `ja` heißt: ein Ersatz ist zulässig.
    @key 10008215/p83/abs1/satz1
    @key 10008215/p83/abs1/z1
    @key 10008215/p83/abs1/z2
    @key 10008215/p83/abs1/s1/satz1
    @key 10008215/p83/abs1/s1/satz4 -/
def fahrtkostenZulaessig (notwendig nurStadtverkehr behandlungNachgewiesen : Wertung) (meter : Nat) : Wertung :=
  GSVG.KvGeld.fahrtkostenZulaessig notwendig nurStadtverkehr behandlungNachgewiesen meter

/-- Der Anlass der Fahrt: für die Vorsorgeuntersuchung ordnet § 61a Abs 2 den Ersatz nach Maßgabe des § 83 Abs 1 an, sonst ‚können‘ die Kosten ersetzt werden. -/
inductive Anlass where
  | behandlung
  | vorsorgeuntersuchung
  deriving DecidableEq, Repr

/-- §§ 61a Abs 2, 83 Abs 1, 69 Abs 7: Ist Ersatz zu leisten? `satzungSiehtVor`: die Satzung sieht für diese Fahrt Ersatz vor (§ 83 Abs 1 verweist auf sie; die Satzung 2026
    erst über 20 km). `ja`: Pflicht (nur Vorsorge), `nein`: Voraussetzungen fehlen, `offen`: Ersatz liegt im Ermessen oder die Satzung ist nicht geklärt.
    @key 10008215/p61a/abs2
    @key 10008215/p69/abs7 -/
def fahrtersatzPflicht (a : Anlass) (notwendig nurStadtverkehr nachgewiesen satzungSiehtVor : Wertung) (meter : Nat) : Wertung :=
  match und (fahrtkostenZulaessig notwendig nurStadtverkehr nachgewiesen meter) satzungSiehtVor with
  | nein => nein
  | w => match a with
    | .vorsorgeuntersuchung => w
    | .behandlung => offen

/-- § 83 Abs 1 Satz 3 des Schlussteils: Bei Kindern und gebrechlichen Personen auch für eine Begleitperson, wenn die Satzung es vorsieht.
    @key 10008215/p83/abs1/s1/satz3 -/
def begleitperson (satzungSiehtVor kindOderGebrechlich : Wertung) : Wertung := ASVG.Krankenbehandlung133.begleitperson satzungSiehtVor kindOderGebrechlich

/-- § 83 Abs 1 Satz 5 des Schlussteils: für den Kostenanteil gilt § 63 Abs 4 (Vorschreibung, Monatsfrist, 10 v. H. Zuschlag, `Leistungen.behandlungsbeitragNachZahlung`).
    @key 10008215/p83/abs1/s1/satz5 -/
def kostenanteilNachZahlung (anteil : Nat) (vorschreibung zahlung : Datum) : Nat := Leistungen.behandlungsbeitragNachZahlung anteil vorschreibung zahlung

/-- § 83 Abs 2: Bei gehunfähig Erkrankten zu besonderen Untersuchungen und Behandlungen können Beförderungskosten über ärztlichen Antrag übernommen werden.
    @key 10008215/p83/abs2 -/
def gehunfaehigTransportZulaessig (gehunfaehig notwendig aerztlicherAntrag : Wertung) : Wertung :=
  GSVG.KvGeld.gehunfaehigTransportZulaessig gehunfaehig notwendig aerztlicherAntrag

/-- § 83 Abs 3: Pflichtleistung sind die Beförderung zur oder von der Krankenanstalt, wenn Zustand oder Entfernung sie erfordern (Satz 1), und der Transport von der Unfallstelle zur Wohnung
    bei Unfällen im Inland (Satz 2).
    @key 10008215/p83/abs3/satz1
    @key 10008215/p83/abs3/satz2 -/
def transportPflichtleistung (anstaltspflege zustandOderEntfernungErfordert unfallImInland transportVonUnfallstelleZurWohnung : Wertung) : Wertung :=
  GSVG.KvGeld.transportZuUebernehmen anstaltspflege zustandOderEntfernungErfordert (und unfallImInland transportVonUnfallstelleZurWohnung)

/-- § 83 Abs 4: Bergungskosten und Beförderung bis ins Tal werden bei Unfällen in Ausübung von Sport und Touristik nicht ersetzt; sonst sagt der Absatz nichts.
    @key 10008215/p83/abs4 -/
def bergungErsetzt (unfallBeiSportOderTouristik : Wertung) : Wertung := GSVG.KvGeld.bergungErsetzt unfallBeiSportOderTouristik

/-- § 83 Abs 5 (auch § 65a Abs 2 Z 4, § 70a Abs 2 Z 3, § 70b Abs 2, § 72 Abs 1 Z 4): Die Satzung kann bei Rehabilitation, erweiterter Heilbehandlung und Krankheitsverhütung die Reisekosten als
    freiwillige Leistung vorsehen: ohne Satzungsregel nichts, sonst kein feststehender Anspruch.
    @key 10008215/p83/abs5
    @key 10008215/p65a/abs2/z4
    @key 10008215/p70a/abs2/z3
    @key 10008215/p70b/abs2/satz1
    @key 10008215/p72/abs1/z4 -/
def freiwilligeReisekosten (satzungSiehtVor : Wertung) : Wertung := if satzungSiehtVor = nein then nein else offen

theorem bkuvg_fahrtkosten_fuenf_km :
    fahrtkostenZulaessig ja nein ja 5001 = ja ∧ fahrtkostenZulaessig ja nein ja 5000 = nein ∧ fahrtkostenZulaessig ja ja ja 9000 = nein ∧
    fahrtkostenZulaessig ja nein nein 9000 = nein ∧ fahrtersatzPflicht .vorsorgeuntersuchung ja nein ja ja 5001 = ja ∧ fahrtersatzPflicht .vorsorgeuntersuchung ja nein ja nein 5001 = nein ∧
    fahrtersatzPflicht .behandlung ja nein ja ja 5001 = offen ∧ fahrtersatzPflicht .vorsorgeuntersuchung ja nein ja ja 5000 = nein ∧
    fahrtersatzPflicht .behandlung ja nein ja ja 5000 = nein ∧ fahrtersatzPflicht .vorsorgeuntersuchung offen nein ja ja 9000 = offen := by
  decide

theorem bkuvg_transport_beispiele :
    gehunfaehigTransportZulaessig ja ja ja = ja ∧ gehunfaehigTransportZulaessig ja ja nein = nein ∧
    transportPflichtleistung ja ja nein nein = ja ∧ transportPflichtleistung ja nein nein nein = nein ∧ transportPflichtleistung nein nein ja ja = ja ∧
    transportPflichtleistung nein nein nein ja = nein ∧ bergungErsetzt ja = nein ∧ bergungErsetzt nein = offen ∧
    begleitperson ja ja = ja ∧ begleitperson nein ja = nein ∧ reisekostenImAusmass ja ja = ja ∧ reisekostenImAusmass nein ja = nein ∧
    freiwilligeReisekosten nein = nein ∧ freiwilligeReisekosten ja = offen ∧
    kostenanteilNachZahlung 1000 ⟨2027, 2, 5⟩ ⟨2027, 3, 6⟩ = 1100 := by
  decide

/-! ## Satzung 2026 der BVAEB: Fahrtkosten (AVSV Nr. 73/2025, §§ 24 und 25) -/

/-- Satzung § 25: der höchste Ersatz der Fahrtkosten in Cent. 16 Cent je Kilometer, mit Begleitperson 22 Cent für beide; nichts bei einer Fahrt bis 20 km oder mit öffentlichen Verkehrsmitteln im
    Stadtgebiet. Gerechnet wird auf ganze Kilometer abwärts (Lesart). Ein Rechtsanspruch besteht nicht (§ 24 Abs 2); die tatsächlichen Kosten begrenzen den Betrag. Vor 2026 keine Antwort. -/
def satzungFahrtkostenHoechstens (tag : Datum) (meter : Nat) (oeffentlichImStadtgebiet begleitperson : Bool) : Option Nat :=
  if tag.lt ⟨2026, 1, 1⟩ then none
  else if oeffentlichImStadtgebiet || decide (meter ≤ 20000) then some 0
  else some (meter / 1000 * (if begleitperson then 22 else 16))

theorem bkuvg_satzung_fahrtkosten :
    satzungFahrtkostenHoechstens ⟨2025, 12, 31⟩ 30000 false false = none ∧ satzungFahrtkostenHoechstens ⟨2027, 1, 4⟩ 20000 false false = some 0 ∧
    satzungFahrtkostenHoechstens ⟨2027, 1, 4⟩ 20001 false false = some 320 ∧ satzungFahrtkostenHoechstens ⟨2027, 1, 4⟩ 35500 false true = some 770 ∧
    satzungFahrtkostenHoechstens ⟨2027, 1, 4⟩ 35500 true false = some 0 ∧
    satzungFahrtkostenHoechstens ⟨2026, 1, 1⟩ 30000 false false = some 480 ∧ satzungFahrtkostenHoechstens ⟨2027, 1, 4⟩ 20979 false false = some 320 := by
  decide

end AustrianLawLean.BKUVG.KvAnstalt
