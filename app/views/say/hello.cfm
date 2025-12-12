
<cfoutput>
    #helper()#
<h1>Hello World!</h1>
<p>Current time: <cfoutput>#time#</cfoutput></p>
<p>Time to say <cfoutput>#linkTo(text="goodbye", action="goodbye")#?</cfoutput></p>
<p> Time to say <cfoutput>#linkTo(text="goodbye", action="goodbye")#?</cfoutput></p>
</cfoutput>