import AustrianLawLean.ASVG.Erstattungskodex351c

/-!
# Erstattungskodex: Aufnahme, Bereiche und Medikamente außerhalb des Kodex (§ 30b Abs 1 Z 4 ASVG)

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 30b (`NOR40259062`).

Geltung: die am 29. Dezember 2026 geltende Fassung. Das Verfahren der Aufnahme, die Preise und die Streichung regeln
`ASVG.Erstattungskodex351c` (§§ 351c bis 351j); hier steht nur, was § 30b selbst sagt.

Zitate:
* **§ 30b Abs 1 Z 4 Schlussteil Satz 1 ASVG:** „Arzneispezialitäten und Stoffe für magistrale Zubereitungen können nur dann als
  Leistung der Krankenbehandlung auf Rechnung eines Sozialversicherungsträgers abgegeben werden, wenn sie im Erstattungskodex
  angeführt sind (§ 350).“
* **§ 30b Abs 1 Z 4 Schlussteil Satz 2 ASVG:** „In begründeten Einzelfällen ist die Erstattungsfähigkeit auch dann gegeben, wenn
  die Arzneispezialität nicht im Erstattungskodex angeführt ist, aber die Behandlung aus zwingenden therapeutische Gründen
  notwendig ist und damit die Verschreibung in diesen Einzelfällen nicht mit Arzneispezialitäten aus dem Erstattungskodex
  durchgeführt werden kann.“
* **§ 30b Abs 1 Z 4 lit b Satz 4 ASVG** (Auszug): „höchstens der ermittelte EU-Durchschnittspreis verrechnet werden.“

## Rechtsprechung

RIS abgefragt am 29. Dezember 2026: Justiz (‚ASVG §30b‘: 0 Treffer unter der Norm; Suchwort ‚Erstattungskodex‘ 11
Rechtssätze; Volltextsuche nach zwingenden therapeutischen Gründen 3 Entscheidungstexte: 10ObS75/06m, 10ObS104/12k, 2Ob67/26f,
gelesen), VfGH (‚ASVG §30b‘: 2), VwGH (‚ASVG §30b‘: 0).
* **OGH RS0083806** (10ObS62/89 ua, zum Heilmittelverzeichnis): »Den Patienten der österreichischen Sozialversicherung können
  vielmehr alle erhältlichen Medikamente verordnet werden, wenn dies im einzelnen Behandlungsfall den gesetzlich festgelegten
  Kriterien einer ausreichenden, zweckmäßigen und das Maß des Notwendigen nicht überschreitenden Krankenbehandlung dient.«
* **OGH 10ObS75/06m** (2006, `ECLI:AT:OGH0002:2006:010OBS00075.06M.0627.000`): Auch der Erstattungskodex schränkt den Anspruch
  auf notwendige Heilmittel nicht ein (dort mit Verweis auf 10 ObS 12/06x und 10 ObS 22/06t); ein im Kodex stehendes Mittel,
  das wirkte, schloss den Ersatz des teureren Mittels aus.
* **OGH 10ObS104/12k** (2012, `ECLI:AT:OGH0002:2012:010OBS00104.12K.1023.000`): Der OGH selbst (Pkt 1, `ECLI:AT:OGH0002:2012:010OBS00104.12K.1023.000`): »auf Kosten der Sozialversicherung nur nach ärztlicher Bewilligung des ärztlichen (vormals chef- und kontrollärztlichen) Dienstes der Sozialversicherungsträger verschrieben werden«.
  So für Arzneispezialitäten außerhalb des Kodex. Das Fehlen der Bewilligung kostet den Anspruch auf eine notwendige Leistung
  aber nicht. Dort zu § 31 Abs 3 Z 12 (alt), gleicher Wortlaut.
* **OGH 2Ob67/26f** (7. 10. 2026, `ECLI:AT:OGH0002:2026:0020OB00067.26F.1007.000`): Der Kodex regelt die Abgabe auf Kosten der
  Kassen nicht abschließend; außerhalb wird bei zwingenden therapeutischen Gründen erstattet. Der Fall selbst betrifft die
  Preisgrenze des § 351c Abs 9a.

## Spannungen

### Kodex und Anspruch auf Krankenbehandlung

**Art:** Höchstgericht
**Wortlaut:** „können nur dann als Leistung der Krankenbehandlung auf Rechnung eines Sozialversicherungsträgers abgegeben
werden, wenn sie im Erstattungskodex angeführt sind“
**Rechtsprechung:** Der Kodex schränkt den Anspruch auf die nach § 133 Abs 2 notwendigen Heilmittel nicht ein (RS0083806,
10ObS75/06m).
**Modell:** Außerhalb des Kodex führt nur der Weg des Satzes 2 zu ja und nur fehlende Notwendigkeit zu nein; sonst bleibt es
offen (`ausserhalbDesKodex`).

* **Wortlaut:** Satz 2 schreibt „zwingenden therapeutische Gründen“ (fehlendes n); die Lesart ist ‚therapeutischen‘.
* **lit a ohne „höchstens“:** Beim roten Bereich „darf … der ermittelte EU-Durchschnittspreis verrechnet werden“, bei lit b
  „höchstens“. Das Modell schließt für die rote Box nichts aus (`preisZulaessig`); die Rückzahlung rechnet
  `ASVG.Erstattungskodex351c.rueckzahlungRot`.

## Befunde

* **Medikament außerhalb des Kodex** (`asvg_ausserhalb_kodex_bei_zwingenden_gruenden`): Ist die Behandlung aus zwingenden
  therapeutischen Gründen nötig und mit Medikamenten aus dem Kodex nicht durchführbar, ist das Medikament erstattungsfähig;
  es braucht die Bewilligung des ärztlichen Dienstes.

## Annahmen

* Die drei Bereiche sind die von `ASVG.Erstattungskodex351c.Box`.
* notwendigNach133: ob das Mittel nach § 133 Abs 2 das Maß des Notwendigen wahrt; wer das verneint, bekommt auch bei
  angenommenen zwingenden Gründen nichts (beides zusammen ist nicht möglich).

## Nicht modelliert

* Was der Versicherte gegen eine verweigerte Bewilligung tun kann (Kostenersatz beantragen, Leistungsklage beim Sozialgericht,
  so RS0115257 zur Hauskrankenpflege), ist nicht modelliert.
* @nicht-modelliert 10008147/p30b/abs1/z4/satz2: Ordnung nach ATC-Code.
* @nicht-modelliert 10008147/p30b/abs1/z4/satz3: Einleitung zur Zuordnung zu den Bereichen.
* @nicht-modelliert 10008147/p30b/abs1/z4/lita/satz1: Befristete Zuordnung zum roten Bereich; die Aufnahme rechnet `ASVG.Erstattungskodex351c.aufnahmeRot`.
* @nicht-modelliert 10008147/p30b/abs1/z4/litb/satz1: Kriterien des gelben Bereichs; die Aufnahme rechnet `ASVG.Erstattungskodex351c.aufnahmeGelbMoeglich`.
* @nicht-modelliert 10008147/p30b/abs1/z4/litc/satz2: Aufnahme kann sich auf Verwendungen beziehen (Ermessen).
* @nicht-modelliert 10008147/p30b/abs1/z4/s1/satz4-5: Verfahrensordnung nach § 351g und Heilmittel-Evaluierungs-Kommission (Organisation).

Mutationsprüfung (`tools/mutiere.py`): 37 von 38 gültigen Mutanten getötet. Gleichwertig: vertauschte Argumente von
`ausnahmeNachSatz2` (die Und-Verknüpfung ist vertauschbar).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 30b Abs 1 Z 4 ASVG (Erstattungskodex), OGH RS0083806, 10ObS75/06m | `asvg_ausserhalb_kodex_bei_zwingenden_gruenden`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Erstattungsfaehigkeit30b

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG.Erstattungskodex351c (Box)

/-- § 30b Abs 1 Z 4 Satz 1: Aufzunehmen sind zugelassene, erstattungsfähige und gesichert lieferbare Arzneispezialitäten, die
    Wirkung und Nutzen annehmen lassen. Fehlt ein Merkmal, ist die Aufnahme ausgeschlossen; sind alle erfüllt, folgt allein noch
    kein ja (Verfahren und Ermessen, §§ 351c ff).
    @key p30b/abs1/z4/satz1 -/
def aufnahmeMoeglich (zugelassen erstattungsfaehig gesichertLieferbar : Bool) (wirkungUndNutzen : Wertung) : Wertung :=
  if !(zugelassen && erstattungsfaehig && gesichertLieferbar) || wirkungUndNutzen = .nein then nein else offen

example : aufnahmeMoeglich true true true ja = offen ∧ aufnahmeMoeglich false true true ja = nein ∧
    aufnahmeMoeglich true false true ja = nein ∧ aufnahmeMoeglich true true false ja = nein ∧
    aufnahmeMoeglich true true true nein = nein ∧ aufnahmeMoeglich true true true offen = offen := by decide

/-- § 30b Abs 1 Z 4 lit a bis c: Braucht die Abgabe die ärztliche Bewilligung? Rot immer; gelb ja, außer der Dachverband ersetzt
    sie bei bestimmten Verwendungen durch eine nachfolgende Kontrolle; grün nein.
    @key p30b/abs1/z4/lita/satz2
    @key p30b/abs1/z4/litb/satz2
    @key p30b/abs1/z4/litb/satz3
    @key p30b/abs1/z4/litc/satz1 -/
def bewilligungErforderlich (bereich : Box) (bestimmteVerwendung durchKontrolleErsetzt : Bool) : Bool :=
  match bereich with
  | .rot => true
  | .gelb => !(bestimmteVerwendung && durchKontrolleErsetzt)
  | .gruen => false

example : bewilligungErforderlich .rot true true = true ∧ bewilligungErforderlich .gelb false true = true ∧
    bewilligungErforderlich .gelb true false = true ∧ bewilligungErforderlich .gelb true true = false ∧
    bewilligungErforderlich .gruen false false = false := by decide

/-- § 30b Abs 1 Z 4 lit a Satz 3 und lit b Satz 4: Darf für eine Arzneispezialität des Bereichs dem Träger der Preis preisCent
    verrechnet werden? Gelb: höchstens der EU-Durchschnittspreis. Rot: Der Satz erlaubt den EU-Durchschnittspreis und sagt nichts
    über darüber. Grün: keine Regel.
    @key p30b/abs1/z4/lita/satz3
    @key p30b/abs1/z4/litb/satz4 -/
def preisZulaessig (bereich : Box) (preisCent euDurchschnittCent : Nat) : Wertung :=
  match bereich with
  | .gelb => if euDurchschnittCent < preisCent then nein else offen
  | .rot => if preisCent = euDurchschnittCent then ja else offen
  | .gruen => offen

example : preisZulaessig .gelb 101 100 = nein ∧ preisZulaessig .gelb 100 100 = offen ∧ preisZulaessig .rot 100 100 = ja ∧
    preisZulaessig .rot 101 100 = offen ∧ preisZulaessig .rot 99 100 = offen ∧ preisZulaessig .gruen 101 100 = offen := by decide

/-- § 30b Abs 1 Z 4 lit d: Stoffe für magistrale Zubereitungen gelten als grüner Bereich, außer sie sind auf Empfehlung der
    Heilmittel-Evaluierungs-Kommission ausdrücklich im gelben angeführt.
    @key p30b/abs1/z4/litd -/
def bereichMagistral (ausdruecklichGelbAufEmpfehlung : Bool) : Box := if ausdruecklichGelbAufEmpfehlung then .gelb else .gruen

example : bereichMagistral true = .gelb ∧ bereichMagistral false = .gruen := by decide

/-- § 30b Abs 1 Z 4 Schlussteil Satz 2: Die Erstattungsfähigkeit außerhalb des Kodex verlangt zwingende therapeutische Gründe
    (zwingendeGruende), und die Verschreibung ist damit nicht mit Mitteln des Kodex möglich (ohneKodexAlternative).
    @key p30b/abs1/z4/s1/satz2 -/
def ausnahmeNachSatz2 (zwingendeGruende ohneKodexAlternative : Wertung) : Wertung := und zwingendeGruende ohneKodexAlternative

/-- § 30b Abs 1 Z 4 Schlussteil Satz 1 bis 2, RS0083806 und 10ObS75/06m: Ist ein nicht angeführtes Mittel auf Kosten der Kasse
    erstattungsfähig? Ohne Notwendigkeit nach § 133 Abs 2 nein; mit den Gründen des Satzes 2 ja; sonst offen (Text gegen
    Rechtsprechung).
    @key p30b/abs1/z4/s1/satz1 -/
def ausserhalbDesKodex (zwingendeGruende ohneKodexAlternative notwendigNach133 : Wertung) : Wertung :=
  if notwendigNach133 = .nein then nein
  else if ausnahmeNachSatz2 zwingendeGruende ohneKodexAlternative = .ja then ja
  else offen

/-- § 30b Abs 1 Z 4 Schlussteil Satz 3: Die Mittel außerhalb des Kodex unterliegen der ärztlichen Bewilligung.
    @key p30b/abs1/z4/s1/satz3 -/
def bewilligungAusserhalb (imKodex : Bool) : Wertung := if imKodex then offen else ja

example : ausserhalbDesKodex ja ja ja = ja ∧ ausserhalbDesKodex ja ja offen = ja ∧ ausserhalbDesKodex ja ja nein = nein ∧
    ausserhalbDesKodex nein ja ja = offen ∧ ausserhalbDesKodex ja nein ja = offen ∧ ausserhalbDesKodex offen ja ja = offen ∧
    ausserhalbDesKodex ja offen offen = offen := by decide

example : bewilligungAusserhalb false = ja ∧ bewilligungAusserhalb true = offen := by decide

/-- **Satz:** Zwingende therapeutische Gründe ohne Alternative im Kodex machen das Mittel erstattungsfähig, wenn die
    Notwendigkeit nicht verneint ist, und es braucht die Bewilligung. -/
theorem asvg_ausserhalb_kodex_bei_zwingenden_gruenden (notwendig : Wertung) (h : notwendig ≠ nein) :
    ausserhalbDesKodex ja ja notwendig = ja ∧ bewilligungAusserhalb false = ja := by
  cases notwendig <;> simp_all [ausserhalbDesKodex, ausnahmeNachSatz2, und, bewilligungAusserhalb]

/-- **Satz:** Ohne Notwendigkeit nach § 133 Abs 2 gibt es das Mittel nie auf Kassenkosten. -/
theorem asvg_ohne_notwendigkeit_nie (zwingend ohneAlternative : Wertung) :
    ausserhalbDesKodex zwingend ohneAlternative nein = nein := by
  simp [ausserhalbDesKodex]

end AustrianLawLean.ASVG.Erstattungsfaehigkeit30b
