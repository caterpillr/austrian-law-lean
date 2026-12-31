import AustrianLawLean.MarkSchG.Schutz
import AustrianLawLean.Grundlagen.Datum

/-!
# Marke: Ausschlussgründe und geschützte Zeichen (§§ 4 bis 7 und 9 MSchG 1970)

Ergänzt `Schutz.lean`: Dort sind die Ausschlussgründe Z 1, 6 und 9 bis 12 des § 4 Abs 1 nur eine Sammelwertung
`sonstigerAusschluss`. Hier wird sie aus den Tatsachen gerechnet (`sonstigerAusschlussW`). Dazu kommen die Hürde für Marken mit
Wappen oder Auszeichnungen (§ 5), das Benutzungsverbot für Hoheits- und Prüfzeichen samt Strafe (§§ 6 und 7) und die
Kennzeichnungspflicht kraft Verordnung (§ 9).

Fassung: RIS, MSchG (Gesetzesnummer `10002180`): § 4 (`NOR40209563`), § 5 (`NOR12028525`), § 6 (`NOR40024986`), § 7 (`NOR12041056`), § 9 (`NOR12036267`).

Zitate:
* **§ 4 Abs 1 Z 1 MSchG:** „ausschließlich bestehen a) aus Staatswappen, aus Staatsfahnen oder anderen staatlichen Hoheitszeichen oder
  aus Wappen inländischer Gebietskörperschaften, b) aus amtlichen Prüfungs- oder Gewährzeichen, die im Inland oder nach Maßgabe einer im
  Bundesgesetzblatt zu verlautbarenden Kundmachung (§ 6 Abs. 2) in einem ausländischen Staat für dieselben Waren oder
  Dienstleistungen, für die die Marke bestimmt ist, oder für ähnliche Waren oder Dienstleistungen eingeführt sind, c) aus Zeichen
  internationaler Organisationen, denen ein Mitgliedsland des Pariser Verbandes zum Schutz des gewerblichen Eigentums als Mitglied
  angehört, sofern die Zeichen im Bundesgesetzblatt kundgemacht worden sind und ihre Eintragung als Marke geeignet ist, beim Publikum den
  Eindruck einer Verbindung zu der betreffenden Organisation hervorzurufen oder das Publikum über das Bestehen einer solchen Verbindung
  irrezuführen.“
* **§ 4 Abs 1 Z 6 MSchG:** „ausschließlich aus der Form oder einem anderen charakteristischen Merkmal bestehen, die beziehungsweise das
  durch die Art der Ware selbst bedingt ist oder zur Erreichung einer technischen Wirkung erforderlich ist oder der Ware einen
  wesentlichen Wert verleiht;“
* **§ 4 Abs 1 Z 12 MSchG:** „aus einer im Einklang mit den Unionsvorschriften oder den österreichischen Rechtsvorschriften oder
  internationalen Übereinkünften, denen die Union oder die Republik Österreich angehört, zu Sortenschutzrechten eingetragenen früheren
  Sortenbezeichnung bestehen oder diese in ihren wesentlichen Elementen wiedergeben und die sich auf Pflanzensorten derselben Art oder eng
  verwandter Arten beziehen.“
* **§ 5 MSchG:** „Marken, die eine Auszeichnung oder eines der im § 4 Abs. 1 Z 1 erwähnten Zeichen als Bestandteile enthalten, dürfen,
  sofern die Benützung gesetzlichen Beschränkungen unterliegt, nur registriert werden, nachdem das Recht zur Benützung der Auszeichnung
  oder des Zeichens nachgewiesen worden ist.“
* **§ 6 Abs 1 MSchG:** „Es ist untersagt, im geschäftlichen Verkehr zur Kennzeichnung von Waren oder Dienstleistungen oder als
  Bestandteil von Waren- oder Dienstleistungskennzeichnungen unbefugt das Staatswappen, die Staatsfahne, ein anderes staatliches
  Hoheitszeichen oder das Wappen einer inländischen Gebietskörperschaft oder ohne Zustimmung der Berechtigten die im § 4 Abs. 1 Z 1 lit.
  c genannten Zeichen zu benutzen. Ebenfalls untersagt ist die Benutzung eines Prüfungs- oder Gewährzeichens ohne Zustimmung der das
  Prüfungs- oder Gewährzeichen verleihenden Behörde zur Kennzeichnung oder als Bestandteil der Kennzeichnung solcher Waren oder
  Dienstleistungen, für die das Zeichen eingeführt ist, oder ähnlicher Waren oder Dienstleistungen.“
* **§ 6 Abs 2 Satz 1 MSchG:** „Auf ausländische staatliche Hoheitszeichen und amtliche Prüfungs- oder Gewährzeichen ist Abs. 1 nur
  anzuwenden, wenn eine zwischenstaatliche Vereinbarung oder Gegenseitigkeit besteht und wenn das ausländische Zeichen im
  Bundesgesetzblatt kundgemacht worden ist.“
* **§ 6 Abs 3 MSchG:** „Wer dem Verbot (Abs. 1) zuwiderhandelt, wird von der Bezirksverwaltungsbehörde mit Geldstrafe bis zu 218 €
  oder mit Arrest bis zu einem Monat bestraft. Bei erschwerenden Umständen können diese Strafen auch nebeneinander verhängt werden.“
* **§ 7 MSchG:** „§ 4 Abs. 1 Z 1 und die §§ 5 und 6 gelten auch für Darstellungen, die der amtlichen Ausführungsform der Auszeichnung
  oder des Zeichens ähnlich sind. Befugt geführte Auszeichnungen und Zeichen der im § 4 Abs. 1 Z 1 bezeichneten Art können jedoch auch
  dann, wenn sie anderen derartigen Auszeichnungen oder Zeichen ähnlich sind, Bestandteile von Marken bilden (§ 5) und zur Kennzeichnung
  von Waren oder Dienstleistungen benutzt werden (§ 6).“
* **§ 9 MSchG:** „Der Bundesminister für wirtschaftliche Angelegenheiten kann, wenn dies zur leichteren Feststellung der Herkunft von
  Waren einer bestimmten Gattung wegen ihrer Beschaffenheit, insbesondere Gefährlichkeit, oder aus volkswirtschaftlichen Gründen
  geboten ist, anordnen, daß derartige Waren nur in Verkehr gesetzt werden dürfen, wenn sie mit einer eingetragenen Marke in einer durch
  die Verordnung zu bezeichnenden Weise versehen sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltung

§ 4 gilt in der heutigen Fassung seit 14. Jänner 2019 (§ 81c Abs 1). Ob eine davor eingereichte, noch offene Anmeldung nach der alten
Fassung zu prüfen ist, sagt das Übergangsrecht nicht ausdrücklich (§ 77f betrifft Löschungsanträge); `sonstigerAusschlussW` antwortet für
Anmeldetage davor mit offen. Die §§ 5 bis 7 sind seit dem 1. Jänner 2002 (Euro-Betrag in § 6 Abs 3) unverändert.

## Annahmen

* Ob ein Zeichen ein staatliches Hoheitszeichen ist, ob es durch die Art der Ware bedingt ist und dergleichen, gibt der Aufruf als
  Wertung vor. Die Kundmachungen zu § 4 Abs 1 Z 1 lit c prüft die Gruppe `Gruppen/Embleme.lean` (`ausgeschlossenNachLitC`); deren Ergebnis
  ist hier die Eingabe orgZeichen.
* Die Unionsregeln zu Ursprungsangaben, Weinen und Spezialitäten (§ 4 Abs 1 Z 9 bis 11) sind nicht gelesen; ob sie den Schutz
  ausschließen, ist je eine Wertung.

## Nicht modelliert

* @nicht-modelliert 10002180/p4/abs1/z1/litc/satz2: verweist nur auf die Art der Kundmachung (§ 6 Abs 2 letzter Satz), ohne eigene Folge für die Anmeldung
* @nicht-modelliert 10002180/p5/t1/satz2: Fundstellenangabe ohne Regelungsinhalt
* @nicht-modelliert 10002180/p6/abs2/satz2: Ordnungsvorschrift für den Inhalt der Kundmachung; keine Rechtsfolge für den Benutzer

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4 bis 7, 9 MSchG 1970 | `sonstiger_ausschluss_sperrt_die_eintragung`, `auslaendisches_hoheitszeichen_braucht_gegenseitigkeit`, `strafe_nebeneinander_nur_erschwert`, `befugt_gefuehrtes_zeichen_trotz_aehnlichkeit`

namespace AustrianLawLean.MarkSchG.Eintragung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)

/-- Die heutige Fassung der Ausschlussgründe des § 4 Abs 1 gilt seit diesem Tag (§ 81c Abs 1). -/
def fassungsbeginn : Datum := ⟨2019, 1, 14⟩

/-- Die Tatsachen zu § 4 Abs 1 Z 1: Zeichen, die ausschließlich aus Hoheitszeichen bestehen.
    @key 10002180/p4/abs1/z1/satz1
    @key 10002180/p7/t1/satz1 -/
structure Hoheit where
  /-- Das Zeichen besteht ausschließlich aus dem betreffenden Zeichen (Z 1 Einleitung). -/
  ausschliesslich : Wertung
  /-- lit a: Staatswappen, Staatsfahne, anderes staatliches Hoheitszeichen oder Wappen einer inländischen Gebietskörperschaft, **oder
      eine der amtlichen Ausführungsform ähnliche Darstellung** (§ 7 Satz 1). -/
  wappenOderFahne : Wertung
  /-- lit b: amtliches Prüfungs- oder Gewährzeichen, eingeführt im Inland oder nach Kundmachung im Ausland, oder eine ähnliche
      Darstellung (§ 7 Satz 1). -/
  pruefzeichen : Wertung
  /-- lit b: eingeführt für dieselben oder ähnliche Waren oder Dienstleistungen wie jene der Marke. -/
  gleicheOderAehnlicheWaren : Wertung
  /-- lit c: Zeichen einer internationalen Organisation nach einer Kundmachung (Ergebnis von `Gruppen.Embleme.ausgeschlossenNachLitC`,
      ohne die Voraussetzung ‚ausschließlich‘, die oben steht), auch bei bloß ähnlicher Darstellung (§ 7 Satz 1). -/
  orgZeichen : Wertung
  deriving Repr

/-- § 4 Abs 1 Z 1 lit a bis c: ausgeschlossen, wenn das Zeichen ausschließlich aus einem der drei besteht.
    @key 10002180/p4/abs1/z1/lita
    @key 10002180/p4/abs1/z1/litb
    @key 10002180/p4/abs1/z1/litc/satz1 -/
def Hoheit.ausschlussW (h : Hoheit) : Wertung :=
  und h.ausschliesslich (oder h.wappenOderFahne (oder (und h.pruefzeichen h.gleicheOderAehnlicheWaren) h.orgZeichen))

/-- Die Tatsachen zu § 4 Abs 1 Z 6 (Formmarken). -/
structure Form where
  /-- Besteht ausschließlich aus der Form oder einem anderen charakteristischen Merkmal. -/
  ausschliesslichMerkmal : Wertung
  /-- Durch die Art der Ware selbst bedingt. -/
  artBedingt : Wertung
  /-- Zur Erreichung einer technischen Wirkung erforderlich. -/
  technischNoetig : Wertung
  /-- Verleiht der Ware einen wesentlichen Wert. -/
  wesentlicherWert : Wertung
  deriving Repr

/-- § 4 Abs 1 Z 6: die drei Gründe stehen alternativ.
    @key 10002180/p4/abs1/z6 -/
def Form.ausschlussW (f : Form) : Wertung :=
  und f.ausschliesslichMerkmal (oder f.artBedingt (oder f.technischNoetig f.wesentlicherWert))

/-- Die Tatsachen zu § 4 Abs 1 Z 12 (Sortenbezeichnungen). -/
structure Sorte where
  /-- Es gibt eine frühere Sortenbezeichnung, die im Sortenschutz eingetragen ist (Unionsrecht, österreichisches Recht oder Abkommen). -/
  fruehereEingetragen : Wertung
  /-- Das Zeichen besteht aus ihr oder gibt sie in ihren wesentlichen Elementen wieder. -/
  bestehtOderWiedergibt : Wertung
  /-- Es bezieht sich auf Pflanzensorten derselben Art oder eng verwandter Arten. -/
  verwandteArt : Wertung
  deriving Repr

/-- § 4 Abs 1 Z 12.
    @key 10002180/p4/abs1/z12 -/
def Sorte.ausschlussW (s : Sorte) : Wertung :=
  und s.fruehereEingetragen (und s.bestehtOderWiedergibt s.verwandteArt)

/-- Die Gründe Z 1, 6 und 9 bis 12 des § 4 Abs 1 zusammen: die Sammelwertung `sonstigerAusschluss` der Eintragungsprüfung. Vor dem
    14. Jänner 2019 (Anmeldetag) antwortet die Funktion offen (Kopf, Geltung).
    @key 10002180/p4/abs1/satz1
    @key 10002180/p4/abs1/z9
    @key 10002180/p4/abs1/z10
    @key 10002180/p4/abs1/z11 -/
def sonstigerAusschlussW (anmeldetag : Datum) (h : Hoheit) (f : Form) (ursprungsangabe wein spezialitaet : Wertung) (s : Sorte) :
    Wertung :=
  if Datum.lt anmeldetag fassungsbeginn then .offen
  else oder h.ausschlussW (oder f.ausschlussW (oder ursprungsangabe (oder wein (oder spezialitaet s.ausschlussW))))

/-- Kein Grund nach Z 1: Ausgangsfall für Beispiele. -/
def Hoheit.keine : Hoheit := ⟨.nein, .nein, .nein, .nein, .nein⟩
/-- Kein Grund nach Z 6. -/
def Form.keine : Form := ⟨.nein, .nein, .nein, .nein⟩
/-- Kein Grund nach Z 12. -/
def Sorte.keine : Sorte := ⟨.nein, .nein, .nein⟩

/-- Ein Zeichen, das einen dieser Gründe erfüllt, ist nach `Schutz.registrierung` ausgeschlossen, auch wenn alles andere passt und
    Verkehrsgeltung besteht. -/
theorem sonstiger_ausschluss_sperrt_die_eintragung (z : Schutz.Zeichen) (h : z.sonstigerAusschluss = .ja) :
    Schutz.registrierung z = .ausgeschlossen := by
  have ha : z.ausgeschlossenW = .ja := by
    unfold Schutz.Zeichen.ausgeschlossenW Schutz.Zeichen.nichtHeilbarW
    rw [h]
    generalize z.eintragungsfaehigW = a
    generalize z.sittenwidrig = b
    generalize z.taeuschend = c
    generalize z.heilbarW = d
    generalize z.verkehrsdurchgesetzt = e
    cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> rfl
  unfold Schutz.registrierung
  simp [ha]

/-- Beispiele: je Ausschlussgrund ein `ja`; lit b nur für gleiche oder ähnliche Waren; wer nicht ausschließlich aus dem Zeichen besteht,
    ist nicht nach Z 1 ausgeschlossen; vor dem 14. Jänner 2019 offen, ab diesem Tag gerechnet. -/
example :
    let tag : Datum := ⟨2027, 1, 4⟩
    let n : Wertung := .nein
    sonstigerAusschlussW tag { Hoheit.keine with ausschliesslich := .ja, wappenOderFahne := .ja } .keine n n n .keine = .ja ∧
    sonstigerAusschlussW tag { Hoheit.keine with ausschliesslich := .nein, wappenOderFahne := .ja } .keine n n n .keine = .nein ∧
    sonstigerAusschlussW tag { Hoheit.keine with ausschliesslich := .ja, pruefzeichen := .ja, gleicheOderAehnlicheWaren := .ja }
      .keine n n n .keine = .ja ∧
    sonstigerAusschlussW tag { Hoheit.keine with ausschliesslich := .ja, pruefzeichen := .ja } .keine n n n .keine = .nein ∧
    sonstigerAusschlussW tag { Hoheit.keine with ausschliesslich := .ja, orgZeichen := .ja } .keine n n n .keine = .ja ∧
    sonstigerAusschlussW tag .keine { Form.keine with ausschliesslichMerkmal := .ja, artBedingt := .ja } n n n .keine = .ja ∧
    sonstigerAusschlussW tag .keine { Form.keine with ausschliesslichMerkmal := .ja, technischNoetig := .ja } n n n .keine = .ja ∧
    sonstigerAusschlussW tag .keine { Form.keine with ausschliesslichMerkmal := .ja, wesentlicherWert := .ja } n n n .keine = .ja ∧
    sonstigerAusschlussW tag .keine { Form.keine with artBedingt := .ja } n n n .keine = .nein ∧
    sonstigerAusschlussW tag .keine .keine .ja n n .keine = .ja ∧
    sonstigerAusschlussW tag .keine .keine n .ja n .keine = .ja ∧
    sonstigerAusschlussW tag .keine .keine n n .ja .keine = .ja ∧
    sonstigerAusschlussW tag .keine .keine n n n ⟨.ja, .ja, .ja⟩ = .ja ∧
    sonstigerAusschlussW tag .keine .keine n n n ⟨.ja, .ja, .nein⟩ = .nein ∧
    sonstigerAusschlussW tag .keine .keine n n n ⟨.ja, .nein, .ja⟩ = .nein ∧
    sonstigerAusschlussW tag .keine .keine n n n ⟨.nein, .ja, .ja⟩ = .nein ∧
    sonstigerAusschlussW tag .keine .keine n n n .keine = .nein ∧
    sonstigerAusschlussW ⟨2019, 1, 13⟩ .keine .keine .ja n n .keine = .offen ∧
    sonstigerAusschlussW fassungsbeginn .keine .keine .ja n n .keine = .ja := by decide

/-- § 5 und § 7 Satz 1: sperrt § 5 die Eintragung einer Marke, die eine Auszeichnung oder ein Zeichen nach § 4 Abs 1 Z 1 als
    Bestandteil enthält? `aehnlich` steht für Darstellungen, die der amtlichen Ausführungsform ähnlich sind (§ 7 Satz 1). Befugt geführte
    ähnliche Zeichen dürfen Bestandteil sein (§ 7 Satz 2). `ja` heißt: gesperrt; `nein` heißt nur: nicht nach § 5.
    @key 10002180/p5/t1/satz1
    @key 10002180/p7/t1/satz1
    @key 10002180/p7/t1/satz2 -/
def paragraf5Sperrt (enthaeltZeichen aehnlichAmtlich : Wertung) (beschraenkt : Wertung) (befugtNachgewiesen : Bool) : Wertung :=
  und (oder enthaeltZeichen aehnlichAmtlich) (und beschraenkt (if befugtNachgewiesen then .nein else .ja))

/-- Wer sein Recht zur Benützung nachgewiesen hat, den sperrt § 5 nicht, auch wenn das Zeichen dem amtlichen nur ähnlich ist. -/
theorem befugt_gefuehrtes_zeichen_trotz_aehnlichkeit (e a b : Wertung) :
    paragraf5Sperrt e a b true = .nein := by
  cases e <;> cases a <;> cases b <;> rfl

/-- Beispiele zu § 5: gesperrt ohne Nachweis, auch bei bloß ähnlicher Darstellung; ohne gesetzliche Beschränkung nicht gesperrt. -/
example :
    paragraf5Sperrt .ja .nein .ja false = .ja ∧ paragraf5Sperrt .nein .ja .ja false = .ja ∧
    paragraf5Sperrt .ja .nein .nein false = .nein ∧ paragraf5Sperrt .nein .nein .ja false = .nein ∧
    paragraf5Sperrt .ja .nein .offen false = .offen ∧ paragraf5Sperrt .ja .nein .ja true = .nein := by decide

/-- §§ 1, 4 und 5 zusammen: Steht der Eintragung weder § 1 oder § 4 (`Schutz.Zeichen.eintragbarW`) noch § 5 (`paragraf5Sperrt`)
    entgegen? `ja` sagt nichts über ältere Rechte (Widerspruch, Löschung nach §§ 30 ff) und die Anmeldeunterlagen (§ 16).
    @key 10002180/p5/t1/satz1 -/
def eintragbarSamtParagraf5 (z : Schutz.Zeichen) (paragraf5 : Wertung) : Wertung := und z.eintragbarW (nicht paragraf5)

/-- Sperrt § 5, ist das Zeichen nicht eintragbar, so gut es sonst auch ist. -/
theorem gesperrt_nach_paragraf5_nicht_eintragbar (z : Schutz.Zeichen) : eintragbarSamtParagraf5 z .ja = .nein := by
  unfold eintragbarSamtParagraf5
  generalize z.eintragbarW = e
  cases e <;> rfl

/-- § 5 lässt ein gutes Zeichen offen, solange offen ist, ob er sperrt, und hindert es nicht, wenn er nicht sperrt. -/
example :
    let gut : Schutz.Zeichen :=
      ⟨.ja, .ja, .nein, .nein, .nein, .nein, .nein, .nein, .nein⟩
    eintragbarSamtParagraf5 gut .nein = .ja ∧ eintragbarSamtParagraf5 gut .offen = .offen ∧
    eintragbarSamtParagraf5 gut .ja = .nein ∧ eintragbarSamtParagraf5 {} .nein = .offen := by decide

/-- § 10 Abs 1: die Rechte aus der eingetragenen Marke gelten ‚vorbehaltlich der Wahrung älterer Rechte‘. Macht die Eintragung allein vor
    älteren Rechten sicher? Besteht ein älteres Recht (`aelteresRecht`), nein; sonst offen, weil die Eintragung darüber nichts entscheidet.
    Ob und wie die Marke zu löschen ist (§§ 30 ff), rechnet dieses Modul nicht. -/
def sicherVorAelterenRechten (aelteresRecht : Wertung) : Wertung :=
  match aelteresRecht with
  | .ja => .nein
  | _ => .offen

/-- Die Eintragung allein ergibt nie ein Ja. -/
theorem eintragung_allein_sichert_nie (a : Wertung) : sicherVorAelterenRechten a ≠ .ja := by
  cases a <;> decide

example : sicherVorAelterenRechten .ja = .nein ∧ sicherVorAelterenRechten .nein = .offen ∧ sicherVorAelterenRechten .offen = .offen := by
  decide

/-- Die Art des Zeichens nach § 6 Abs 1. -/
inductive Zeichenart where
  /-- Staatswappen, Staatsfahne, anderes staatliches Hoheitszeichen oder Wappen einer inländischen Gebietskörperschaft. -/
  | inlandHoheit
  /-- Zeichen einer internationalen Organisation (§ 4 Abs 1 Z 1 lit c). -/
  | organisation
  /-- Inländisches Prüfungs- oder Gewährzeichen. -/
  | pruefzeichen
  /-- Ausländisches staatliches Hoheitszeichen oder Prüfungs- oder Gewährzeichen. -/
  | auslaendisch (pruefzeichen : Bool)
  deriving DecidableEq, Repr

/-- Der Sachverhalt der Benutzung nach § 6 und § 7. -/
structure ZeichenNutzung where
  art : Zeichenart
  /-- Im geschäftlichen Verkehr zur Kennzeichnung von Waren oder Dienstleistungen oder als Bestandteil davon. -/
  geschaeftlichZurKennzeichnung : Bool
  /-- Befugt (Hoheitszeichen) oder mit Zustimmung der Berechtigten beziehungsweise der verleihenden Behörde. -/
  befugtOderZugestimmt : Bool
  /-- Nur Prüfzeichen: für Waren oder Dienstleistungen, für die es eingeführt ist, oder ähnliche. -/
  eingefuehrteOderAehnlicheWaren : Bool
  /-- Nur ausländische Zeichen: zwischenstaatliche Vereinbarung oder Gegenseitigkeit. -/
  vereinbarungOderGegenseitigkeit : Bool
  /-- Nur ausländische Zeichen: im Bundesgesetzblatt kundgemacht. -/
  kundgemacht : Bool
  deriving DecidableEq, Repr

/-- § 6 Abs 1 und 2 (mit § 7 Satz 1 für ähnliche Darstellungen): Ist die Benutzung untersagt? `false` heißt nur: nicht nach § 6.
    @key 10002180/p6/abs1/satz1
    @key 10002180/p6/abs1/satz2
    @key 10002180/p6/abs2/satz1 -/
def benutzungUntersagt (n : ZeichenNutzung) : Bool :=
  n.geschaeftlichZurKennzeichnung && !n.befugtOderZugestimmt &&
    match n.art with
    | .inlandHoheit | .organisation => true
    | .pruefzeichen => n.eingefuehrteOderAehnlicheWaren
    | .auslaendisch p =>
      n.vereinbarungOderGegenseitigkeit && n.kundgemacht && (!p || n.eingefuehrteOderAehnlicheWaren)

/-- Ausländische Zeichen sind ohne Vereinbarung oder Gegenseitigkeit oder ohne Kundmachung nicht nach § 6 untersagt. -/
theorem auslaendisches_hoheitszeichen_braucht_gegenseitigkeit (n : ZeichenNutzung) (p : Bool) (ha : n.art = .auslaendisch p)
    (h : n.vereinbarungOderGegenseitigkeit = false ∨ n.kundgemacht = false) : benutzungUntersagt n = false := by
  unfold benutzungUntersagt
  rw [ha]
  rcases h with h | h <;> simp [h]

/-- Beispiele zu § 6: Wappen ohne Befugnis untersagt; mit Befugnis, privat oder bei Prüfzeichen für unähnliche Waren nicht; ausländische
    Zeichen nur mit Vereinbarung oder Gegenseitigkeit und Kundmachung. -/
example :
    let n : ZeichenNutzung := ⟨.inlandHoheit, true, false, false, false, false⟩
    benutzungUntersagt n = true ∧ benutzungUntersagt { n with befugtOderZugestimmt := true } = false ∧
    benutzungUntersagt { n with geschaeftlichZurKennzeichnung := false } = false ∧
    benutzungUntersagt { n with art := .organisation } = true ∧
    benutzungUntersagt { n with art := .pruefzeichen } = false ∧
    benutzungUntersagt { n with art := .pruefzeichen, eingefuehrteOderAehnlicheWaren := true } = true ∧
    benutzungUntersagt { n with art := .auslaendisch false, vereinbarungOderGegenseitigkeit := true } = false ∧
    benutzungUntersagt { n with art := .auslaendisch false, kundgemacht := true } = false ∧
    benutzungUntersagt { n with art := .auslaendisch false, vereinbarungOderGegenseitigkeit := true, kundgemacht := true } = true ∧
    benutzungUntersagt { n with art := .auslaendisch true, vereinbarungOderGegenseitigkeit := true, kundgemacht := true } = false ∧
    benutzungUntersagt { n with
      art := .auslaendisch true, vereinbarungOderGegenseitigkeit := true, kundgemacht := true,
      eingefuehrteOderAehnlicheWaren := true } = true := by decide

/-- § 6 Abs 3: Höchstmaß der Geldstrafe in Cent (218 €). -/
def geldstrafeHoechstCent : Nat := 21800

/-- § 6 Abs 3: Höchstdauer des Arrests in Monaten. -/
def arrestHoechstMonate : Nat := 1

/-- Ab diesem Tag lautet der Strafbetrag auf Euro (`NOR40024986`). -/
def strafeAb : Datum := ⟨2002, 1, 1⟩

/-- § 6 Abs 3: Ist eine Strafe dieser Höhe für eine Tat vom Tag `tattag` zulässig? Geldstrafe in Cent und Arrest in Tagen; `arrestImMonat`
    sagt, ob der Arrest höchstens einen Monat dauert. Beide zugleich nur bei erschwerenden Umständen. Vor dem 1. Jänner 2002 ist offen
    (die Fassung in Schilling ist hier nicht gerechnet). `ja` heißt: innerhalb des gesetzlichen Rahmens.
    @key 10002180/p6/abs3/satz1
    @key 10002180/p6/abs3/satz2 -/
def strafrahmenEingehalten (tattag : Datum) (geldCent arrestTage : Nat) (arrestImMonat erschwerend : Bool) : Wertung :=
  if Datum.lt tattag strafeAb then .offen
  else ofBool (geldCent ≤ geldstrafeHoechstCent && (arrestTage == 0 || arrestImMonat) &&
    (geldCent == 0 || arrestTage == 0 || erschwerend))

/-- Geld und Arrest nebeneinander gibt es nur bei erschwerenden Umständen. -/
theorem strafe_nebeneinander_nur_erschwert (d : Datum) (g a : Nat) (m : Bool) (hg : g ≠ 0) (ha : a ≠ 0)
    (hd : Datum.lt d strafeAb = false) : strafrahmenEingehalten d g a m false = .nein := by
  have h1 : (g == 0) = false := by simp [hg]
  have h2 : (a == 0) = false := by simp [ha]
  unfold strafrahmenEingehalten
  simp [hd, h1, h2, ofBool]

/-- Grenzen zu § 6 Abs 3: 218 € ja, 218,01 € nein; mit Arrest allein nur bis zu einem Monat; vor 2002 offen. -/
example :
    strafrahmenEingehalten ⟨2027, 1, 4⟩ 21800 0 true false = .ja ∧
    strafrahmenEingehalten ⟨2027, 1, 4⟩ 21801 0 true false = .nein ∧
    strafrahmenEingehalten ⟨2027, 1, 4⟩ 0 30 true false = .ja ∧
    strafrahmenEingehalten ⟨2027, 1, 4⟩ 0 40 false false = .nein ∧
    strafrahmenEingehalten ⟨2027, 1, 4⟩ 21800 30 true true = .ja ∧
    strafrahmenEingehalten ⟨2027, 1, 4⟩ 100 1 true false = .nein ∧
    strafrahmenEingehalten ⟨2001, 12, 31⟩ 100 0 true false = .offen ∧
    strafrahmenEingehalten strafeAb 100 0 true false = .ja ∧ arrestHoechstMonate = 1 := by decide

/-- § 9: Dürfen Waren in Verkehr gesetzt werden, was die Markenkennzeichnung betrifft? `verordnung`: eine Verordnung nach § 9
    erfasst diese Warengattung (ob es eine gibt, ist nicht geprüft). `nein` bei erfasster Ware ohne die vorgeschriebene eingetragene
    Marke; ohne Verordnung beantwortet § 9 nichts (offen), er erlaubt nichts.
    @key 10002180/p9/t1 -/
def inverkehrsetzenNachParagraf9 (verordnung : Wertung) (markeWieVorgeschrieben : Bool) : Wertung :=
  if !markeWieVorgeschrieben && verordnung == .ja then .nein else .offen

/-- Beispiele zu § 9. -/
example :
    inverkehrsetzenNachParagraf9 .ja false = .nein ∧ inverkehrsetzenNachParagraf9 .nein false = .offen ∧
    inverkehrsetzenNachParagraf9 .offen false = .offen ∧ inverkehrsetzenNachParagraf9 .ja true = .offen := by decide

/-- Grenzen: erster Tag der Fassung, einzelne Voraussetzungen der drei Gruppen und 1./2. Jänner 2002. -/
example :
    let t : Datum := ⟨2027, 1, 4⟩
    let n : Wertung := .nein
    sonstigerAusschlussW ⟨2019, 1, 13⟩ .keine .keine .ja n n .keine = .offen ∧
    sonstigerAusschlussW ⟨2019, 1, 14⟩ .keine .keine .ja n n .keine = .ja ∧
    sonstigerAusschlussW t { Hoheit.keine with ausschliesslich := .ja } .keine n n n .keine = .nein ∧
    sonstigerAusschlussW t { Hoheit.keine with wappenOderFahne := .ja } .keine n n n .keine = .nein ∧
    sonstigerAusschlussW t { Hoheit.keine with ausschliesslich := .ja, gleicheOderAehnlicheWaren := .ja } .keine n n n .keine = .nein ∧
    sonstigerAusschlussW t .keine { Form.keine with ausschliesslichMerkmal := .ja } n n n .keine = .nein ∧
    sonstigerAusschlussW t .keine .keine n n n { Sorte.keine with bestehtOderWiedergibt := .ja, verwandteArt := .ja } = .nein ∧
    sonstigerAusschlussW t .keine .keine n n n { Sorte.keine with fruehereEingetragen := .ja, verwandteArt := .ja } = .nein ∧
    sonstigerAusschlussW t .keine .keine n n n { Sorte.keine with fruehereEingetragen := .ja, bestehtOderWiedergibt := .ja } = .nein ∧
    strafrahmenEingehalten ⟨2001, 12, 31⟩ 100 0 false false = .offen ∧ strafrahmenEingehalten ⟨2002, 1, 1⟩ 100 0 false false = .ja ∧
    strafrahmenEingehalten t 0 1 false false = .nein := by decide

end AustrianLawLean.MarkSchG.Eintragung
