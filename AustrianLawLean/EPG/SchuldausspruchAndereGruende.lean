import AustrianLawLean.EPG.Aufloesung
import AustrianLawLean.EheG.Verschuldensausspruch

/-!
# Schuldausspruch bei Auflösung aus anderen Gründen (§ 18 EPG)

Wird die Partnerschaft nicht wegen Verschuldens (§ 17) aufgelöst, sagt das Urteil unter Umständen trotzdem, wen ein Verschulden
trifft. Abs 1 bis 3 sind § 61 EheG nachgebildet und rechnen mit dessen Funktionen.

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0, EPG (Gesetzesnummer `20006586`): § 18 (`NOR40112719`), seit 1. Jänner
2010.

Daneben zum Vergleich: § 61 EheG (`NOR40192570`) und § 14 EPG (`NOR40192578`, seit 1. Juli 2018, davor `NOR40112715`).

Zitate:
* **§ 18 Abs 1 EPG:** „Wird die eingetragene Partnerschaft nach § 15 Abs. 2 oder 3 auf Klage und Widerklage aufgelöst und trifft nur einen Teil ein Verschulden, so ist dies im Urteil auszusprechen.“
* **§ 18 Abs 2 EPG:** „Wird die eingetragene Partnerschaft lediglich auf Grund des § 15 Abs. 2 aufgelöst und hätte die beklagte Partei zur Zeit der Erhebung der Klage oder später auf Auflösung wegen Verschuldens der klagenden Partei klagen können, so ist auch ohne Erhebung einer Widerklage auf Antrag der beklagten Partei auszusprechen, dass die klagende Partei ein Verschulden trifft. Hatte die beklagte Partei bei der Klageerhebung das Recht, die Auflösung wegen Verschuldens der klagenden Partei zu begehren, bereits verloren, so ist dem Antrag gleichwohl stattzugeben, wenn dies der Billigkeit entspricht.“
* **§ 18 Abs 3 EPG:** „Wird die eingetragene Partnerschaft nach § 15 Abs. 3 aufgelöst und hat die klagende Partei die Zerrüttung allein oder überwiegend verschuldet, so ist dies auf Antrag der beklagten Partei im Urteil auszusprechen.“
* **§ 18 Abs 4 EPG:** „Wird die eingetragene Partnerschaft aus den Gründen des § 14 Abs. 1 aufgelöst, so ist in den Fällen der Z 1 bis 4 derjenige eingetragene Partner als schuldig zu erklären, der den Auflösungsgrund bei Begründung der eingetragenen Partnerschaft kannte, in den Fällen der Z 5 und 6 derjenige eingetragene Partner, von dem oder mit dessen Wissen die Täuschung oder die Drohung verübt worden ist.“
* **§ 18 Abs 5 EPG:** „Wird in demselben Rechtsstreit Auflösung aus Gründen des § 14 und des § 15 begehrt, so ist die Schuld des eingetragenen Partners, die das Auflösungsbegehren nach § 15 oder einen Schuldantrag gegenüber diesem Begehren rechtfertigt, im Schuldausspruch zu berücksichtigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Materialien

ErläutRV 485 BlgNR XXIV. GP, Zu § 18, gelesen am 24. Dezember 2026: Abs 5 ‚entspricht im Wesentlichen dem § 18 der 1.
Durchführungsverordnung zum Ehegesetz‘.

## Rechtsprechung

Abgefragt am 24. Dezember 2026: „EPG §18“ (Justiz und VfGH) 0 Treffer, Volltextsuche ‚§ 18 EPG‘ 0 Treffer. Gelesen (Volltext):
OGH 10 ObS 46/15k (2. 9. 2015, `ECLI:AT:OGH0002:2015:010OBS00046.15K.0902.000`) nennt die Auflösung nach § 18 Abs 3 EPG nur bei
den Unterhaltsfolgen (kein dem § 69 Abs 2 EheG entsprechender Anspruch), nicht zum Ausspruch selbst.
Zur Parallelbestimmung § 61 EheG (61 Treffer, 30 gelesen, siehe `EheG.Verschuldensausspruch`), ergangen zum Eherecht:
* **OGH RS0057233** (`ECLI:AT:OGH0002:1971:RS0057233`, zu § 61 Abs 2 EheG): »Ein Antrag nach § 61 Abs 2 EheG kann als Rechtsmißbrauch sittlich nicht gerechtfertigt sein«.

Einordnung: Ob der Antrag nach § 18 Abs 2 EPG ebenso rechtsmissbräuchlich sein kann, ist nicht entschieden; `rechtsmissbrauch`
ist eine Wertung (Lesart der Übertragung): Solange offen ist, ob der Antrag missbräuchlich ist, bleibt das Ergebnis offen.

## Spannungen

Keine; zum EPG gibt es keine Rechtssätze zu § 18.

## Befunde

* **Befund:** Bei Auflösung wegen eines Willensmangels wird schuldig erklärt, wer den Grund kannte oder die Täuschung oder Drohung
  verübt hat oder davon wusste, auch ohne Antrag (`epgSchuldNachWillensmangel`).
* **Befund:** Die übrigen Aussprüche entsprechen dem Eherecht; bei Abs 2 und 3 braucht es einen Antrag der beklagten Partei
  (`epgSchuldWieEheg`).

Zu Abs 4: Die Zählung des § 14 Abs 1 ist seit 2010 gleich, die Verweise auf die Z 1 bis 6 passen also. Die Fassung seit 1. Juli
2018 (BGBl. I Nr. 59/2017) stellt in Z 1 auf die beschränkte Partnerschaftsfähigkeit ab (davor beschränkte Geschäftsfähigkeit) und
nennt die fehlende Einwilligung des gesetzlichen Vertreters nicht mehr; Abs 2 Z 2 und Abs 3 sind aufgehoben. Anders als bei Abs 2
und 3 braucht es keinen Antrag.

**Annahmen:** (1) `lediglichAbs2`: die Partnerschaft wird allein nach § 15 Abs 2 aufgelöst. (2) Abs 4 wird je Partner geprüft;
haben beide den Grund gekannt, erfüllen beide das Merkmal. (3) Vor dem 1. Jänner 2010 gibt es keine Partnerschaft.

## Nicht modelliert

* Der Schuldausspruch bei Verschuldensauflösung (§ 17): `EPG.Aufloesung`. Unterhaltsfolgen: `EPG.Unterhalt`.
* Wann ein Antrag sittlich nicht gerechtfertigt ist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 18 EPG (Ausspruch bei Auflösung ohne Verschuldensklage) | `epgSchuldWieEheg`, `epgSchuldAusspruchBeispiele`, `epgSchuldNachWillensmangel`, `epgSchuldBeruecksichtigen`

namespace AustrianLawLean.EPG.SchuldausspruchAndereGruende

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.EPG.Aufloesung (Willensmangel)
open AustrianLawLean.EheG.Verschuldensausspruch (Partei Klagerecht ausspruch61Abs1 ausspruch61Abs2 ausspruch61Abs3)

/-- § 18 Abs 1 EPG: Wen nennt das Urteil, wenn auf Klage und Widerklage nach § 15 Abs 2 oder 3 aufgelöst wird und nur einen ein
    Verschulden trifft? `none`: Abs 1 greift nicht. Rechnet wie § 61 Abs 1 EheG.
    * @key 20006586/p18/abs1 -/
def ausspruchAbs1 (klageUndWiderklage nach15Abs2Oder3 klaegerSchuld beklagterSchuld : Bool) : Option Partei :=
  ausspruch61Abs1 (klageUndWiderklage && nach15Abs2Oder3) klaegerSchuld beklagterSchuld

/-- § 18 Abs 2 EPG: Ist auf Antrag der beklagten Partei auszusprechen, dass die klagende ein Verschulden trifft? `none`: vor dem
    1. Jänner 2010 keine Partnerschaft. Rechnet wie § 61 Abs 2 EheG; `rechtsmissbrauch` überträgt dessen Rechtsprechung (Lesart).
    * @key 20006586/p18/abs2/satz1
    * @key 20006586/p18/abs2/satz2 -/
def ausspruchAbs2 (schriftsatz : Datum) (lediglichAbs2 antrag : Bool) (r : Klagerecht) (billig rechtsmissbrauch : Wertung) :
    Option Wertung :=
  if Datum.lt schriftsatz ⟨2010, 1, 1⟩ then none
  else some (ausspruch61Abs2 schriftsatz lediglichAbs2 antrag r billig rechtsmissbrauch)

/-- § 18 Abs 3 EPG: Ist bei Auflösung nach § 15 Abs 3 auf Antrag das Verschulden der klagenden Partei auszusprechen? Rechnet wie
    § 61 Abs 3 EheG.
    * @key 20006586/p18/abs3 -/
def ausspruchAbs3 (nach15Abs3 antrag : Bool) (klaegerAlleinOderUeberwiegend : Wertung) : Wertung :=
  ausspruch61Abs3 false nach15Abs3 antrag klaegerAlleinOderUeberwiegend

/-- § 18 Abs 4 EPG: Ist dieser Partner als schuldig zu erklären? `aufgeloestNach14`: aus einem Grund des § 14 Abs 1; `kannteGrund`:
    er kannte den Grund bei der Begründung (Z 1 bis 4); `veruebte`, `wusste`: er hat die Täuschung oder Drohung verübt oder sie
    geschah mit seinem Wissen (Z 5 und 6).
    * @key 20006586/p18/abs4 -/
def schuldigNachAbs4 (aufgeloestNach14 : Bool) (g : Willensmangel) (kannteGrund veruebte wusste : Bool) : Bool :=
  aufgeloestNach14 && match g with
    | .taeuschung => veruebte || wusste
    | .drohung => veruebte || wusste
    | _ => kannteGrund

/-- § 18 Abs 5 EPG: Ist die Schuld nach § 15 im Schuldausspruch zu berücksichtigen? `some true`: ja (in demselben Rechtsstreit
    Gründe nach § 14 und § 15, und die Schuld rechtfertigt das Begehren nach § 15 oder einen Schuldantrag dagegen); `none`: Abs 5
    ordnet nichts an.
    * @key 20006586/p18/abs5 -/
def schuldBeruecksichtigen (begehrtNach14 begehrtNach15 rechtfertigtBegehren rechtfertigtSchuldantrag : Bool) : Option Bool :=
  if begehrtNach14 && begehrtNach15 && (rechtfertigtBegehren || rechtfertigtSchuldantrag) then some true else none

/-- Abs 1 bis 3 rechnen mit den Funktionen zu § 61 EheG, Abs 2 ab 2010 (vorher keine Antwort). -/
theorem epgSchuldWieEheg :
    (∀ kw n k b, ausspruchAbs1 kw n k b = ausspruch61Abs1 (kw && n) k b) ∧
    (∀ s l a r billig m, ausspruchAbs2 s l a r billig m =
      if Datum.lt s ⟨2010, 1, 1⟩ then none else some (ausspruch61Abs2 s l a r billig m)) ∧
    (∀ n a w, ausspruchAbs3 n a w = ausspruch61Abs3 false n a w) :=
  ⟨fun _ _ _ _ => rfl, fun _ _ _ _ _ _ => rfl, fun _ _ _ => rfl⟩

/-- Die Aussprüche an Beispielen, mit den Grenztagen 2009 und 2010. -/
theorem epgSchuldAusspruchBeispiele :
    ausspruchAbs1 true true true false = some .klaeger ∧ ausspruchAbs1 true true false true = some .beklagter ∧
    ausspruchAbs1 true true true true = none ∧ ausspruchAbs1 false true true false = none ∧
    ausspruchAbs1 true false true false = none ∧
    ausspruchAbs2 ⟨2009, 12, 31⟩ true true .beiKlageOderSpaeter .ja .nein = none ∧
    ausspruchAbs2 ⟨2010, 1, 1⟩ true true .beiKlageOderSpaeter .ja .nein = some .ja ∧
    ausspruchAbs2 ⟨2027, 1, 1⟩ true true .beiKlageVerloren .offen .nein = some .offen ∧
    ausspruchAbs2 ⟨2027, 1, 1⟩ true true .beiKlageVerloren .ja .nein = some .ja ∧
    ausspruchAbs2 ⟨2027, 1, 1⟩ true false .beiKlageOderSpaeter .ja .nein = some .nein ∧
    ausspruchAbs2 ⟨2027, 1, 1⟩ false true .beiKlageOderSpaeter .ja .nein = some .nein ∧
    ausspruchAbs2 ⟨2027, 1, 1⟩ true true .nie .ja .nein = some .nein ∧
    ausspruchAbs2 ⟨2027, 1, 1⟩ true true .beiKlageOderSpaeter .ja .offen = some .offen ∧
    ausspruchAbs3 true true .ja = .ja ∧ ausspruchAbs3 true false .ja = .nein ∧ ausspruchAbs3 false true .ja = .nein ∧
    ausspruchAbs3 true true .offen = .offen := by decide

/-- Abs 4: Z 1 bis 4 nach der Kenntnis, Z 5 und 6 nach Verübung oder Wissen; ohne Auflösung nach § 14 niemand. -/
theorem epgSchuldNachWillensmangel :
    schuldigNachAbs4 true .beschraenktePartnerschaftsfaehigkeit true false false = true ∧
    schuldigNachAbs4 true .erklaerungsmangel false true true = false ∧
    schuldigNachAbs4 true .personIrrtum true false false = true ∧
    schuldigNachAbs4 true .umstandsIrrtum false false false = false ∧
    schuldigNachAbs4 true .taeuschung false true false = true ∧ schuldigNachAbs4 true .taeuschung false false true = true ∧
    schuldigNachAbs4 true .taeuschung true false false = false ∧ schuldigNachAbs4 true .drohung false false true = true ∧
    schuldigNachAbs4 true .drohung true false false = false ∧ schuldigNachAbs4 false .taeuschung true true true = false := by decide

/-- Abs 5: Nur beide Gründe zusammen und eine tragende Schuld; sonst sagt der Absatz nichts. -/
theorem epgSchuldBeruecksichtigen :
    schuldBeruecksichtigen true true true false = some true ∧ schuldBeruecksichtigen true true false true = some true ∧
    schuldBeruecksichtigen true true false false = none ∧ schuldBeruecksichtigen false true true true = none ∧
    schuldBeruecksichtigen true false true true = none := by decide

end AustrianLawLean.EPG.SchuldausspruchAndereGruende
