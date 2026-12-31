import AustrianLawLean.Grundlagen.Wertung

/-!
# Angehörige in der Krankenversicherung: Voraussetzungen und Kreis (§ 123 Abs 1 bis 3, 5 bis 11 ASVG)

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 123 (`NOR40275019`). Die
Altersgrenzen (Abs 4) rechnet das Modul `ASVG.Kindeseigenschaft`.

Zitate:
* **§ 123 Abs 1 ASVG:** „Anspruch auf die Leistungen der Krankenversicherung besteht für Angehörige, 1. wenn sie ihren gewöhnlichen
  Aufenthalt im Inland haben und 2. wenn sie weder nach der Vorschrift dieses Bundesgesetzes noch nach anderer gesetzlicher
  Vorschrift krankenversichert sind und auch für sie seitens einer Krankenfürsorgeeinrichtung eines öffentlich-rechtlichen
  Dienstgebers Krankenfürsorge nicht vorgesehen ist.“
* **§ 123 Abs 2 Z 6 ASVG:** „die Pflegekinder, wenn sie vom Versicherten unentgeltlich verpflegt werden oder das Pflegeverhältnis auf
  einer behördlichen Bewilligung beruht.“
* **§ 123 Abs 6 ASVG:** „Kommt eine mehrfache Angehörigeneigenschaft in Betracht, so wird die Leistung nur einmal gewährt.
  Leistungspflichtig ist der Versicherungsträger, bei dem die Leistung zuerst in Anspruch genommen wird.“
* **§ 123 Abs 7 ASVG:** „eine mit dem/der Versicherten nicht verwandte Person, die seit mindestens zehn Monaten mit ihm/ihr in
  Hausgemeinschaft lebt“ „Angehörige/r aus diesen Gründen (lit. a und b) kann nur eine einzige Person sein.“
* **§ 123 Abs 7a ASVG:** „Als Angehörige gelten auch Personen, die eine/n Versicherte/n mit Anspruch auf Pflegegeld zumindest in Höhe
  der Stufe 3 nach § 5 des Bundespflegegeldgesetzes oder nach den Bestimmungen der Landespflegegeldgesetze unter ganz überwiegender
  Beanspruchung ihrer Arbeitskraft nicht erwerbsmäßig in häuslicher Umgebung pflegen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (Justiz) abgefragt am 28. Dezember 2026 (‚ASVG §123‘: 6 Treffer; gelesen RS0113003). VwGH und VfGH nicht abgefragt.
* **OGH RS0113003** (`ECLI:AT:OGH0002:1999:RS0113003`): »Die Angehörigen selbst können Leistungen aus der Krankenversicherung nicht beanspruchen. Nur in Ausnahmefällen, nämlich bei Verwirkung des Leistungsanspruches durch den Versicherten (§§ 88, 142 ASVG), steht dem Angehörigen ein eigener Leistungsanspruch zu.« (Die Funktionen rechnen die Angehörigeneigenschaft, nicht einen eigenen Leistungsanspruch der Angehörigen.)

## Annahmen und Lesarten

* Ob ein Kind die Altersgrenzen des Abs 4 erfüllt, wird nicht hier geprüft; bei Ausbildung im Ausland nur innerhalb von Abs 4 Z 1.
* Abs 7 Satz 1: Dass die zehn Monate auch für verwandte Personen verlangt sind, legt der Wortlaut nicht eindeutig fest (‚oder eine
  mit … nicht verwandte Person, die seit mindestens zehn Monaten …‘). Unter zehn Monaten antwortet das Modul für Verwandte `offen`.
* Berührt ein Sachverhalt das Ausland: In der EU, im EWR und in der Schweiz geht die Verordnung (EG) Nr. 883/2004 vor, mit manchen
  Staaten bestehen Abkommen über soziale Sicherheit. Beides rechnet das Modell nicht.
* Der Zusatzbeitrag für Angehörige (§ 51d) ist nicht gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 123 Abs 1 bis 3, 5 bis 11 ASVG (Angehörige), OGH RS0113003 | `asvg_angehoerige_brauchen_inland`, `asvg_pflegende_ab_stufe_drei`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Angehoerige123

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Alle Voraussetzungen zugleich (`und` über die Liste). -/
private def alle (ws : List Wertung) : Wertung := ws.foldl und ja

/-! ## Abs 1, 5 und 10: allgemeine Voraussetzungen -/

/-- § 123 Abs 1 und 5: gewöhnlicher Aufenthalt im Inland (bei Kindern und Enkeln, `kindOderEnkel`, auch bei Ausbildung im Ausland),
keine eigene Krankenversicherung und keine Krankenfürsorge.
    @key 10008147/p123/abs1
    @key 10008147/p123/abs5 -/
def grundvoraussetzungen (kindOderEnkel : Bool) (aufenthaltInland ausbildungImAusland eigeneVersicherung krankenfuersorge : Wertung) :
    Wertung :=
  und (oder aufenthaltInland (und (ofBool kindOderEnkel) ausbildungImAusland)) (und (nicht eigeneVersicherung) (nicht krankenfuersorge))

/-- § 123 Abs 10: Wer im Ausland eine Erwerbstätigkeit ausübt, die im Inland versicherungspflichtig wäre, oder eine Pension daraus
bezieht, gilt nicht als Angehöriger; ebenso bei einer internationalen Organisation.
    @key 10008147/p123/abs10 -/
def auslandsausschluss (erwerbAusland pensionAusland internationaleOrganisation : Wertung) : Wertung :=
  oder erwerbAusland (oder pensionAusland internationaleOrganisation)

theorem asvg_angehoerige_brauchen_inland (a b c : Wertung) :
    grundvoraussetzungen true nein nein b c = nein ∧ grundvoraussetzungen false ja a ja b = nein ∧
    grundvoraussetzungen true nein ja nein nein = ja ∧ grundvoraussetzungen false nein ja nein nein = nein ∧ auslandsausschluss nein nein nein = nein ∧
    auslandsausschluss nein ja c = ja := by
  cases a <;> cases b <;> cases c <;> decide

/-! ## Abs 2, 3 und 11: Partner und Kinder -/

/-- Das Verhältnis nach Abs 2 und 11. -/
inductive Verhaeltnis123 where
  | ehegatteOderPartner
  | kindOderWahlkind
  | stiefkindOderEnkel
  | pflegekind
  deriving DecidableEq, Repr

/-- § 123 Abs 2 Z 5 und Satz nach Z 6: Die ständige Hausgemeinschaft besteht auch bei vorübergehendem Aufenthalt, Ausbildung,
zeitweiliger Heilbehandlung weiter, und bei Obsorge durch Dritte, die auf Veranlassung der versicherten Person und überwiegend auf
ihre Kosten oder auf Anordnung der Jugendfürsorge oder des Pflegschaftsgerichtes besteht. -/
def hausgemeinschaft (lebtImHaushalt voruebergehendOderAusbildungOderHeilbehandlung obsorgeDritterAufKostenOderAnordnung : Wertung) :
    Wertung :=
  oder lebtImHaushalt (oder voruebergehendOderAusbildungOderHeilbehandlung obsorgeDritterAufKostenOderAnordnung)

/-- § 123 Abs 2: Wer als Ehegatte, Partner oder Kind Angehöriger ist. Die übrigen Angaben zählen nur für die Art, die sie nennt: `hausgemeinschaft` für
Stiefkinder und Enkel, `unentgeltlichOderBewilligt` und `dritterGradImHaushalt` (beide gepflegt und erzogen) für Pflegekinder.
Die Altersgrenzen der Kinder rechnet das Modul `ASVG.Kindeseigenschaft`; `ja` heißt hier nur: im Kreis
(die Altersgrenze nimmt `anspruch` als eigene Eingabe).
    @key 10008147/p123/abs2
    @key 10008147/p123/abs11 -/
def kreis (art : Verhaeltnis123) (gemeinschaft unentgeltlichOderBewilligt dritterGradImHaushalt : Wertung) : Wertung :=
  match art with
  | .ehegatteOderPartner => ja
  | .kindOderWahlkind => ja
  | .stiefkindOderEnkel => gemeinschaft
  | .pflegekind => oder unentgeltlichOderBewilligt dritterGradImHaushalt

/-- Kinder brauchen keine Hausgemeinschaft, Stiefkinder und Enkel schon; Pflegekinder eine der beiden Wege. -/
theorem asvg_stiefkind_braucht_haushalt (g u d : Wertung) :
    kreis .kindOderWahlkind g u d = ja ∧ kreis .stiefkindOderEnkel nein u d = nein ∧
    kreis .pflegekind g nein nein = nein ∧ kreis .pflegekind g nein ja = ja := by
  cases g <;> cases u <;> cases d <;> decide

/-- § 123 Abs 3: Stiefkinder sind die leiblichen Kinder des Ehegatten oder eingetragenen Partners, die nicht von der versicherten
Person abstammen, auch wenn der andere Elternteil lebt. Die Stiefkindschaft bleibt nach der Auflösung der Ehe oder Partnerschaft,
darum fragt die Funktion nicht nach ihr.
    @key 10008147/p123/abs3 -/
def stiefkind (leiblichesKindDesPartners abstammtVonVersicherter : Bool) : Bool :=
  leiblichesKindDesPartners && !abstammtVonVersicherter

theorem asvg_stiefkind_nicht_eigenes (a : Bool) : stiefkind a true = false ∧ stiefkind true false = true := by
  cases a <;> decide

/-! ## Abs 6: mehrfache Angehörigeneigenschaft -/

/-- § 123 Abs 6: Die Leistung wird einmal gewährt; zuständig ist der Träger, bei dem sie zuerst in Anspruch genommen wird.
`inanspruchnahmen` sind die Träger in der Reihenfolge der Inanspruchnahme.
    @key 10008147/p123/abs6 -/
def leistungspflichtig {α : Type} (inanspruchnahmen : List α) : Option α := inanspruchnahmen.head?

theorem asvg_nur_einmal (a b : Nat) : leistungspflichtig [a, b] = some a ∧ leistungspflichtig ([] : List Nat) = none := by
  simp [leistungspflichtig]

/-! ## Abs 7: haushaltsführende Person -/

/-- Verwandtschaft nach Abs 7 Satz 1. -/
inductive Bezug where
  /-- Eltern, Wahl-, Stief-, Pflegeeltern, Kinder, Enkel oder Geschwister (samt Wahl-, Stief- und Pflegekindern). -/
  | imKreis
  | nichtVerwandt
  /-- Verwandt, aber nicht im Kreis des Abs 7. -/
  | anderweitigVerwandt
  deriving DecidableEq, Repr

/-- Die Angaben zur haushaltsführenden Person. -/
structure Haushalt where
  /-- Wie die Person zur versicherten Person steht. -/
  bezug : Bezug
  /-- Monate der Hausgemeinschaft. -/
  monate : Nat
  /-- lit a: Erziehung eines im Haushalt lebenden Kindes unter 18. -/
  erziehtKind : Wertung
  /-- lit b: seit dieser Zeit unentgeltliche Haushaltsführung. -/
  fuehrtHaushalt : Wertung
  /-- Ein arbeitsfähiger Ehegatte oder Partner lebt im Haushalt. -/
  partnerImHaushalt : Wertung
  /-- Schon eine andere Person ist aus diesen Gründen Angehörige. -/
  andereSchon : Wertung
  /-- Satz 2: war aus diesem Grund Angehörige und kann Erziehung oder Haushalt jetzt nicht mehr besorgen. -/
  warAngehoerigJetztVerhindert : Wertung

/-- § 123 Abs 7: Die Person gilt als Angehörige, nach zehn Monaten Hausgemeinschaft, wenn sie ein Kind erzieht oder den Haushalt
führt; beides nur, wenn kein arbeitsfähiger Ehegatte oder Partner im Haushalt lebt (Schlussteil, gilt für lit a und b), und höchstens
eine Person. Wer schon Angehörige war und jetzt nicht mehr kann, bleibt es (Satz 2).
    @key 10008147/p123/abs7 -/
def haushaltsfuehrend (h : Haushalt) : Wertung :=
  alle [oder h.warAngehoerigJetztVerhindert
      (alle [match h.bezug with
          | .imKreis => if 10 ≤ h.monate then ja else offen
          | .nichtVerwandt => ofBool (decide (10 ≤ h.monate))
          | .anderweitigVerwandt => nein,
        oder h.erziehtKind h.fuehrtHaushalt]),
    nicht h.partnerImHaushalt, nicht h.andereSchon]

/-- Zehn Monate sind die Grenze; ein arbeitsfähiger Partner im Haushalt sperrt Erziehung und Haushaltsführung. -/
theorem asvg_haushalt_grenzen :
    haushaltsfuehrend ⟨.nichtVerwandt, 10, ja, nein, nein, nein, nein⟩ = ja ∧
    haushaltsfuehrend ⟨.nichtVerwandt, 9, ja, nein, nein, nein, nein⟩ = nein ∧
    haushaltsfuehrend ⟨.imKreis, 9, ja, nein, nein, nein, nein⟩ = offen ∧
    haushaltsfuehrend ⟨.anderweitigVerwandt, 24, ja, ja, nein, nein, nein⟩ = nein ∧
    haushaltsfuehrend ⟨.nichtVerwandt, 24, ja, nein, ja, nein, nein⟩ = nein ∧
    haushaltsfuehrend ⟨.nichtVerwandt, 24, nein, ja, ja, nein, nein⟩ = nein ∧
    haushaltsfuehrend ⟨.nichtVerwandt, 24, nein, ja, nein, nein, nein⟩ = ja ∧
    haushaltsfuehrend ⟨.nichtVerwandt, 24, ja, ja, nein, ja, nein⟩ = nein ∧
    haushaltsfuehrend ⟨.nichtVerwandt, 24, nein, nein, nein, nein, ja⟩ = ja ∧
    haushaltsfuehrend ⟨.nichtVerwandt, 24, nein, nein, ja, nein, ja⟩ = nein := by decide

/-! ## Abs 7a: pflegende Person -/

/-- Das Verhältnis der pflegenden zur gepflegten Person. -/
inductive Pflegeverhaeltnis where
  | ehegatteOderPartner
  /-- gerade Linie oder bis zum vierten Grad der Seitenlinie verwandt oder verschwägert, Wahl-, Stief- oder Pflegekind, -eltern -/
  | verwandt
  /-- eine Person nach Abs 7 -/
  | personNachAbs7
  | andere
  deriving DecidableEq, Repr

/-- § 123 Abs 7a: Pflegegeld mindestens Stufe 3, ganz überwiegende Beanspruchung, nicht erwerbsmäßig, häuslich, im Kreis. Die Stufe
ist 0, wenn kein Pflegegeld zusteht.
    @key 10008147/p123/abs7a -/
def pflegend (verh : Pflegeverhaeltnis) (stufe : Nat) (ganzUeberwiegend nichtErwerbsmaessig haeuslich : Wertung) : Wertung :=
  alle [ofBool (verh != .andere), ofBool (decide (3 ≤ stufe)), ganzUeberwiegend, nichtErwerbsmaessig, haeuslich]

theorem asvg_pflegende_ab_stufe_drei :
    pflegend .verwandt 3 ja ja ja = ja ∧ pflegend .verwandt 2 ja ja ja = nein ∧ pflegend .andere 7 ja ja ja = nein ∧
    pflegend .ehegatteOderPartner 5 ja nein ja = nein ∧ pflegend .personNachAbs7 4 offen ja ja = offen := by decide

/-! ## Abs 8 und 9: Satzung und Ausschluss nach Berufsgruppen -/

/-- § 123 Abs 8: Die Satzung kann weitere Verwandte und Wahl- und Stiefeltern einbeziehen, wenn sie im Haushalt leben und ganz oder
überwiegend erhalten werden. Ohne Satzung nicht.
    @key 10008147/p123/abs8 -/
def durchSatzung (satzung hausgemeinschaft ueberwiegendErhalten : Wertung) : Wertung :=
  alle [satzung, hausgemeinschaft, ueberwiegendErhalten]

theorem asvg_satzung_noetig (h u : Wertung) : durchSatzung nein h u = nein := by
  cases h <;> cases u <;> decide

/-- Die Kategorien, für die der Ausschluss des Abs 9 gilt. -/
inductive Kategorie where
  | partner
  | kindUndEnkel
  | haushaltsfuehrend
  | pflegend
  | satzung
  deriving DecidableEq, Repr

/-- § 123 Abs 9: Die Berufsgruppen- und Pensionsausschlüsse der lit a bis f gelten nur für Partner und die nach Abs 7, 7a und 8
Genannten, nicht für Kinder und Enkel.
    @key 10008147/p123/abs9 -/
def ausgeschlossen (k : Kategorie) (imAusschlussDerLitAbisF : Wertung) : Wertung :=
  match k with
  | .kindUndEnkel => nein
  | _ => imAusschlussDerLitAbisF

theorem asvg_kinder_nie_nach_abs9 (w : Wertung) : ausgeschlossen .kindUndEnkel w = nein ∧ ausgeschlossen .partner w = w := by
  cases w <;> decide

/-! ## Zusammen -/

/-- § 123: Anspruch des Angehörigen, wenn die Voraussetzungen vorliegen, die Kategorie erfüllt ist, die Altersgrenze des Abs 4
eingehalten ist und weder Abs 9 noch Abs 10 ausschließt. `altersgrenze` kommt bei Kindern und Enkeln aus
`ASVG.Kindeseigenschaft.angehoerig` (bis 18 ohne weiteres, danach nur mit den Gründen des Abs 4); bei allen anderen `ja`. -/
def anspruch (voraussetzungen kategorie altersgrenze ausschlussAbs9 ausschlussAbs10 : Wertung) : Wertung :=
  alle [voraussetzungen, kategorie, altersgrenze, nicht ausschlussAbs9, nicht ausschlussAbs10]

theorem asvg_ausschluss_schlaegt (v k g a : Wertung) :
    anspruch v k g ja a = nein ∧ anspruch v k g a ja = nein ∧ anspruch ja ja ja nein nein = ja := by
  cases v <;> cases k <;> cases g <;> cases a <;> decide

/-- Ein 40-jähriges Kind ohne Grund nach Abs 4 ist im Kreis, hat aber keinen Anspruch; ungeklärtes Alter bleibt offen. -/
example : anspruch ja (kreis .kindOderWahlkind nein nein nein) nein nein nein = nein ∧
    anspruch ja (kreis .kindOderWahlkind nein nein nein) offen nein nein = offen := by decide

/-! ## Weitere Grenzfälle -/

example : hausgemeinschaft nein ja nein = ja ∧ hausgemeinschaft nein nein ja = ja ∧ hausgemeinschaft nein nein nein = nein ∧
    kreis .ehegatteOderPartner nein nein nein = ja ∧ haushaltsfuehrend ⟨.imKreis, 10, ja, nein, nein, nein, nein⟩ = ja ∧
    pflegend .verwandt 3 ja ja nein = nein ∧ durchSatzung ja ja nein = nein ∧ anspruch nein ja ja nein nein = nein := by decide

end AustrianLawLean.ASVG.Angehoerige123
