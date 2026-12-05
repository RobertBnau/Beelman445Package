#' FizzBuzz counting game
#'
#' Fizzbuzz is a counting game that counts to entered parameter
#' If number is divisible by 3, number is replaced by Buzz
#' If number is divisible by 5, number is replaced by Fizz
#' If number is divisible by 15, number is replaced by Fizz-Buzz
#' Otherwise, number remains as number
#'
#'
#' @param n an integer value
#' @return FizzBuzz counting game results
#' @examples
#' FizzBuzz(5)
#' FizzBuzz(15)
#' FizzBuzz(25)
#' @export
FizzBuzz <- function(n){

  if(n <= 0) stop("n must be a positive integer")
  if(is.infinite(n)) stop("n must be a finite integer")

  output <- NULL
  count <- 1:n

  for (i in count){
    if(count[i] %% 15 == 0){
      output[i] = "Fizz-Buzz"
    }
    else if(count[i] %% 5 == 0 && count[i] %% 3 != 0){
      output[i] = "Buzz"
    }
    else if(count[i] %% 3 == 0 && count[i] %% 5 != 0){
      output[i] = "Fizz"
    }
    else{
      output[i] = i
    }

  }

  return(output)
}
