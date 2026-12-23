import AustrianLawLean.AMPFG.Arbeitslosenversicherung

/-!
# Fragen: Arbeitslosenversicherung bei geringem Einkommen

Beispielfragen an `AMPFG.Arbeitslosenversicherung` (Staffel nach § 2a AMPFG bis 2026, Übergang nach § 11 Abs 6 AMPFG ab
2027). Die Antworten gelten im Modell (siehe Dateikopf des Moduls: die Grenzen eines Jahres sind Parameter, betrachtet wird nur
der Arbeitslosenversicherungsbeitrag, nicht Kranken- und Pensionsversicherung oder Lohnsteuer). Stand 10. 12. 2026, Materialien am 23. 12. 2026 ergänzt. Keine
Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Arbeitslosenversicherung

/-! ## Arbeitslosenversicherung bei geringem Einkommen -/

open AMPFG.Arbeitslosenversicherung in
/-- **Frage:** Meine monatliche Beitragsgrundlage liegt 2026 genau auf der ersten Grenze der Staffel nach § 2a AMPFG. Bleibt mir
    nach dem Arbeitslosenversicherungsbeitrag mehr, wenn die Beitragsgrundlage um einen Cent steigt?
    **Antwort:** Nein, weniger: Auf der Grenze beträgt der Anteil 0 Prozent, einen Cent darüber 1 Prozent der ganzen Beitragsgrundlage.
    Das gilt für alle (streng geordneten) Grenzen ab 5 Euro, also auch für die aufgewerteten Beträge des Jahres, die das Modell
    nicht kennt; bei den Grundbeträgen des Gesetzes (1 648 Euro) kostet der Cent 16,48 Euro. -/
theorem frage_ein_cent_mehr (g : Grenzen) (h0 : 5 ≤ g.g1) (h1 : g.g1 < g.g2) (h2 : g.g2 < g.g3) :
    nachAlv g .bestehend 2026 (100 * g.g1 + 1) < nachAlv g .bestehend 2026 (100 * g.g1) ∧
    beitragDn grundbetraege .bestehend 2026 164801 - beitragDn grundbetraege .bestehend 2026 164800 = 1648 :=
  ⟨sprung_weniger_uebrig g .bestehend 2026 h0 h1 h2 .eins (by decide) (sprung_2026 _).1, by decide⟩

open AMPFG.Arbeitslosenversicherung in
/-- **Frage:** Kann ich wegen der Staffel bei höherer Beitragsgrundlage einen niedrigeren Arbeitslosenversicherungsbeitrag zahlen?
    **Antwort:** Nein: Für alle Grenzen, jedes Jahr ab 2026 und beide Lagen des Dienstverhältnisses steigt der Beitrag mit der
    Beitragsgrundlage (schwach); für die Jahre, die § 11 Abs 6 AMPFG nicht nennt, mit der Lesart des Modells (dann 2,95 Prozent).
    Sinken kann nur, was nach dem Beitrag übrig bleibt. -/
theorem frage_mehr_verdienen_weniger_beitrag (g : Grenzen) (dv : Dv) (jahr b b' : Nat) (h : b ≤ b') :
    beitragDn g dv jahr b ≤ beitragDn g dv jahr b' :=
  beitragDn_monoton g dv jahr h

open AMPFG.Arbeitslosenversicherung in
/-- **Frage:** Ich habe seit 2020 eine Teilzeitstelle mit einer Beitragsgrundlage in der ersten Stufe der Staffel. Zahle ich 2029
    noch weniger als den normalen Anteil von 2,95 Prozent?
    **Antwort:** Ja, 1,5 Prozent (§ 11 Abs 6 Z 1 AMPFG für am 31. Dezember 2026 aufrechte Dienstverhältnisse). 2031 sind es
    2,5 Prozent, ab 2032 nennt das Gesetz keinen Satz mehr, dann gilt nach der Lesart des Modells, die die Erläuterungen stützen
    (ErläutRV 523 BlgNR 28. GP), der normale Anteil. Vorausgesetzt
    ist, dass die Beitragsgrundlage in dem Jahr nicht über der aufgewerteten ersten Grenze liegt. -/
theorem frage_teilzeit_2029 :
    anteilDnJahr .bestehend 2029 .eins = 150 ∧ anteilDnJahr .bestehend 2031 .eins = 250 ∧
    anteilDnJahr .bestehend 2032 .eins = 295 := by
  decide

open AMPFG.Arbeitslosenversicherung in
/-- **Frage:** Ich arbeite seit Jahren Teilzeit, meine Beitragsgrundlage liegt in der zweiten Stufe. 2029 nennt das Gesetz
    2,5 Prozent, für 2030 nichts mehr. Zahle ich 2030 wieder nur 1 Prozent wie 2026?
    **Antwort:** Nein, nach der Lesart des Modells: 2030 gilt der normale Anteil von 2,95 Prozent. Die Erläuterungen (ErläutRV
    523 BlgNR 28. GP) sagen, die Staffel solle stufenweise abgeschafft werden; eine Entscheidung dazu fand die Abfrage beim
    VwGH nicht. Der Wortlaut allein ließe auch 1 Prozent zu. Vorausgesetzt ist, dass das Dienstverhältnis schon am
    31. Dezember 2026 bestand, die Beitragsgrundlage auch 2030 in der zweiten Stufe liegt und das Gesetz bis dahin gleich bleibt. -/
theorem frage_teilzeit_2030 :
    anteilDnJahr .bestehend 2029 .zwei = 250 ∧ anteilDnJahr .bestehend 2030 .zwei = 295 ∧ anteilDnJahr .bestehend 2026 .zwei = 100 := by
  decide

open AMPFG.Arbeitslosenversicherung in
/-- **Frage:** Ich beginne im März 2027 eine neue Stelle mit 1 600 Euro Beitragsgrundlage im Monat, die in der ersten Stufe liegt.
    Zahle ich so wenig wie eine Kollegin mit gleicher Beitragsgrundlage, deren Dienstverhältnis schon am 31. Dezember 2026 bestand?
    **Antwort:** Nein: Für neue Dienstverhältnisse beträgt der Satz 2027 in der ersten Stufe 1,0 Prozent, für bestehende 0,5 Prozent
    (§ 11 Abs 6 AMPFG); bei 1 600 Euro sind das 16 Euro im Monat für die neue Stelle und 8 Euro für die bestehende. -/
theorem frage_neue_stelle_2027 :
    beitrag 160000 (anteilDnJahr .neu 2027 .eins) = 1600 ∧ beitrag 160000 (anteilDnJahr .bestehend 2027 .eins) = 800 := by
  decide

open AMPFG.Arbeitslosenversicherung in
/-- **Frage:** Ich bin selbständig und freiwillig arbeitslosenversichert und habe die kleinste Beitragsgrundlage gewählt, ein
    Viertel der Höchstbeitragsgrundlage nach § 48 GSVG (2026: 2 021,25 Euro). Angenommen, sie liegt nicht über der ersten Grenze
    der Staffel: Zahle ich 2027 so wenig wie 2026?
    **Antwort:** Nein, nach der Lesart des Modells: § 11 Abs 6 AMPFG lässt § 2a nur in Abs 1 bis 4 und 7 und nur für
    Dienstverhältnisse weiter gelten, nicht die Regel für Selbständige in Abs 5. 2026 sind es 59,62 Euro (2,95 Prozent), 2027
    119,25 Euro (5,9 Prozent, mit der Höchstbeitragsgrundlage 2026 gerechnet). Eine Entscheidung dazu fand die Abfrage im RIS
    nicht. Ob die Annahme stimmt, hängt von den aufgewerteten Grenzen ab, die das Modell nicht kennt. -/
theorem frage_selbstaendig_2027 (g : Grenzen) (h : bglSelbst .viertel GSVG.Beitragsgrundlage.hbgMonat2026 ≤ 100 * g.g1) :
    beitragSelbstJahr g 2026 (bglSelbst .viertel GSVG.Beitragsgrundlage.hbgMonat2026) = 5962 ∧
    beitragSelbstJahr g 2027 (bglSelbst .viertel GSVG.Beitragsgrundlage.hbgMonat2026) = 11925 :=
  selbstaendig_viertel g h

end AustrianLawLean.Fragen.Arbeitslosenversicherung
