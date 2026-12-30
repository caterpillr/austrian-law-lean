import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Saatgutgesetz 1997: was Inverkehrbringen ist (§ 2 Abs 2 und 3)

RIS, Saatgutgesetz 1997 (Gesetzesnummer `10011033`), geltende Fassung am 30. Dezember 2026.

## Geltungsbeginn

Die gelesene Fassung des § 2 gilt seit 16. Juli 2004; für frühere Tage gibt das Modell `offen`.

Fassung: § 2 (`NOR40053976`), Saatgutgesetz 1997 (Gesetzesnummer `10011033`), seit 16. Juli 2004.

„‚Inverkehrbringen‘ ist das Vorrätighalten zum Verkauf, das Feilhalten, das Verkaufen und jedes sonstige Überlassen im
geschäftlichen Verkehr.“ (§ 2 Abs 2 Satz 1). Gleich steht die Abgabe von Saatgut in Genossenschaften oder sonstigen
Personenvereinigungen an deren Mitglieder (Z 1). Nicht darunter fällt nach § 2 Abs 3 Z 3 die Abgabe für nachweisliche
Züchtungs-, Forschungs- oder Ausstellungszwecke und nach Z 5 „der Austausch von Saatgut zum Schutz pflanzengenetischer
Ressourcen zwischen Landwirten und Saatgutanwendern“.

## Befunde

* Verschenken oder Tauschen ohne geschäftlichen Verkehr ist kein Inverkehrbringen im Sinn des Saatgutgesetzes
  (`privat_tauschen`).

## Annahmen

* **Lesart:** ‚im geschäftlichen Verkehr‘ bezieht sich sicher auf das ‚sonstige Überlassen‘ (Verschenken, Tauschen). Ob ein
  privater Verkauf ohne geschäftlichen Verkehr Inverkehrbringen ist, lässt das Modell `offen`.
* § 2 Abs 3 Z 5 nimmt nur den ‚Austausch‘ aus. Ob auch ein Verkauf darunter fällt, ist `offen`. Nach § 2 Abs 4 legt eine
  Verordnung fest, wann der Austausch nicht zugelassener Sorten zulässig ist (nicht gelesen).
* Geschäftlicher Verkehr ist Tatfrage und Eingabe (`Wertung`).

## Nicht modelliert

* § 2 Abs 2 Z 2 (Verbringen aus Vertrags- und Mitgliedstaaten) und § 2 Abs 3 Z 1, 2, 4, 6 und 7 (Einfuhr aus
  Drittstaaten, Vorstufensaatgut, Eigenbedarf des Landwirts aus eigenem Anbau, Prüf- und Kontrollstellen, Dienstleister).
* § 2 Abs 4 (Verordnung zu den Bedingungen für den Austausch nicht zugelassener Sorten): nicht gelesen.
* Sortenschutz und Pflanzengesundheit sind andere Regeln und nicht geprüft.

## Rechtsprechung

Abgefragt am 30. Dezember 2026: `SaatG §2` beim VwGH (4 Rechtssätze, alle zu 2002/07/0125) und beim BVwG (0 Treffer).
Justiz, VfGH und LVwG nicht abgefragt. Materialien nicht gelesen.
* VwGH 3. 7. 2003, 2002/07/0125 (ECLI:AT:VWGH:2003:2002070125.X01): Die Abgabe an Mitglieder einer Genossenschaft ist
  dem Inverkehrbringen gleich, ohne dass die Genossenschaft Eigentümerin oder verfügungsberechtigt sein muss; der
  Rechtssatz gibt die Erläuterungen wieder, nach denen Abgaben in Vereinen an deren Mitglieder »IN JEDER FORM dem
  Inverkehrbringen gleichsteht«.
* Dieselbe Sache, Rechtssatz X02 (ECLI:AT:VWGH:2003:2002070125.X02): Rückgabe vermischten Saatguts an die Mitglieder
  nach Lohnaufbereitung ist Inverkehrbringen; Z 4 (Eigenbedarf) und Z 7 greifen nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 2 Abs 2 und 3 Z 3 und 5 Saatgutgesetz 1997 (was Inverkehrbringen ist) | `privat_tauschen`, `verein_und_ausnahmen`

namespace AustrianLawLean.SaatG.Inverkehrbringen

open AustrianLawLean.Grundlagen

/-- Beginn der Fassung von § 2 (16. Juli 2004). -/
def fassungBeginn : Datum := ⟨2004, 7, 16⟩

/-- Wie Saatgut den Besitzer wechselt. -/
inductive Abgabe where
  /-- Verkauf (auch Feilhalten und Vorrätighalten zum Verkauf). -/
  | verkauf
  /-- Sonstiges Überlassen: Verschenken oder Tauschen. -/
  | schenkenOderTauschen
  /-- Abgabe in einer Genossenschaft oder sonstigen Personenvereinigung an deren Mitglieder (Z 1). -/
  | anMitglieder
  deriving DecidableEq, Repr

/-- § 2 Abs 2 und Abs 3 Z 3 und 5 am Tag `tag`: Ist die Abgabe `art` Inverkehrbringen? `geschaeftlich`: im geschäftlichen
    Verkehr. `zweckZuechtung`: nachweislich für Züchtungs-, Forschungs- oder Ausstellungszwecke. `erhaltungsAustausch`:
    Austausch zum Schutz pflanzengenetischer Ressourcen zwischen Landwirten und Saatgutanwendern. Die beiden Ausnahmen
    gehen vor; ob auch ein Verkauf ein ‚Austausch‘ sein kann, ist `offen`. Die Abgabe an Mitglieder steht dem Inverkehrbringen gleich. Beim Verschenken oder Tauschen entscheidet der
    geschäftliche Verkehr; beim Verkauf ohne geschäftlichen Verkehr ist es `offen`. Vor dem 16. Juli 2004 `offen`.

    @key 10011033/p2/abs2/satz1
    @key 10011033/p2/abs2/z1
    @key 10011033/p2/abs3/z3
    @key 10011033/p2/abs3/z5
    @nicht-modelliert 10011033/p2/abs1: Begriffsbestimmungen ohne eigene Rechtsfolge in diesem Modul.
    @nicht-modelliert 10011033/p2/abs2/satz2: Einleitung der Gleichstellungen („Dem Inverkehrbringen steht gleich“).
    @nicht-modelliert 10011033/p2/abs2/z2: Verbringen aus Vertrags- und Mitgliedstaaten; kein Tausch unter Privaten.
    @nicht-modelliert 10011033/p2/abs3/satz1: Einleitung der Ausnahmen („ist nicht zu verstehen“).
    @nicht-modelliert 10011033/p2/abs3/z1: Einfuhr aus Drittländern, Durch- und Ausfuhr.
    @nicht-modelliert 10011033/p2/abs3/z2: Vorstufensaatgut.
    @nicht-modelliert 10011033/p2/abs3/z4: Eigenbedarf des Landwirts aus eigenem Anbau.
    @nicht-modelliert 10011033/p2/abs3/z6: Lieferung an amtliche Prüf- und Kontrollstellen.
    @nicht-modelliert 10011033/p2/abs3/z7: Lieferung an Dienstleister zur Verarbeitung oder Verpackung.
    @nicht-modelliert 10011033/p2/abs4: Verordnungsermächtigung zum Austausch nicht zugelassener Sorten; Verordnung nicht gelesen. -/
def inverkehrbringen (tag : Datum) (art : Abgabe) (geschaeftlich : Wertung.Wertung)
    (zweckZuechtung erhaltungsAustausch : Bool) : Wertung.Wertung :=
  if Datum.lt tag fassungBeginn then .offen
  else if zweckZuechtung then .nein
  else if erhaltungsAustausch then (if art = .verkauf then .offen else .nein)
  else match art with
    | .anMitglieder => .ja
    | .schenkenOderTauschen => geschaeftlich
    | .verkauf => Wertung.Wertung.oder geschaeftlich .offen

/-- Verschenken und Tauschen ist nur im geschäftlichen Verkehr Inverkehrbringen; ein Verkauf im geschäftlichen Verkehr ist
    es immer, ohne geschäftlichen Verkehr bleibt er offen. -/
theorem privat_tauschen :
    inverkehrbringen ⟨2026, 5, 1⟩ .schenkenOderTauschen .nein false false = .nein ∧
    inverkehrbringen ⟨2026, 5, 1⟩ .schenkenOderTauschen .ja false false = .ja ∧
    inverkehrbringen ⟨2026, 5, 1⟩ .schenkenOderTauschen .offen false false = .offen ∧
    inverkehrbringen ⟨2026, 5, 1⟩ .verkauf .ja false false = .ja ∧
    inverkehrbringen ⟨2026, 5, 1⟩ .verkauf .nein false false = .offen ∧
    inverkehrbringen ⟨2004, 7, 15⟩ .schenkenOderTauschen .nein false false = .offen ∧
    inverkehrbringen ⟨2004, 7, 16⟩ .schenkenOderTauschen .nein false false = .nein := by
  decide

/-- Die Abgabe an Vereinsmitglieder ist auch ohne geschäftlichen Verkehr Inverkehrbringen; für Züchtung oder zum Schutz
    pflanzengenetischer Ressourcen zwischen Landwirten und Anwendern ist sie es nicht. -/
theorem verein_und_ausnahmen :
    inverkehrbringen ⟨2026, 5, 1⟩ .anMitglieder .nein false false = .ja ∧
    inverkehrbringen ⟨2026, 5, 1⟩ .anMitglieder .nein true false = .nein ∧
    inverkehrbringen ⟨2026, 5, 1⟩ .anMitglieder .nein false true = .nein ∧
    inverkehrbringen ⟨2026, 5, 1⟩ .schenkenOderTauschen .ja false true = .nein ∧
    inverkehrbringen ⟨2026, 5, 1⟩ .verkauf .ja true false = .nein ∧
    inverkehrbringen ⟨2026, 5, 1⟩ .verkauf .ja false true = .offen := by
  decide

end AustrianLawLean.SaatG.Inverkehrbringen
